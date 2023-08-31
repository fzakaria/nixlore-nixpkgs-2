From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud service: erroneous extraOptions parsing/conversion
Date: Thu, 31 Aug 2023 08:20:57 +0000
Message-ID: <252445.c1700581320@nixpkgs.nixlore.dev>
In-Reply-To: <252445@nixpkgs.nixlore.dev>
References: <252445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252445#issuecomment-1700581320
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example "OC\Preview\MP3" is converted to "OCPreviewMP3"

This is how Nix works:

```
nix-repl> "OC\App\FooBar"
"OCAppFooBar"
```

You'd have to patch the evaluator itself to change that.

> Whereas for example "OC\\Preview\\MP3" is converted to "OC\\Preview\\MP3"

Is this an actual problem? AFAICS it's working fine.

> The first issue can be circumvented by an unintuitive rewrite to "filelocking.enabled" = true;

First of all again, this is how Nix works. When writing nginx config you also specify `locations."/"` rather than `locations./` because `/` is the attribute name, but not a valid identifier. Same here.

In fact, converting `memcache.local` to `"memcache.local"` is something I'd consider a very bad idea and I'm opposed to it:

* it's IMHO pretty counter-intuitive to write an attribute-set when the keys get stringified when you're familiar with how the Nix syntax works and why it's not the same as in Nextcloud.
* There are two cases, e.g.
  ```nix
  {
    redis = {
      host = "foo"; port = 2342;
    };
  }
  ```

  which must be transformed to
  ```php
  [ 'redis' => ['host' => 'foo', 'port' => 2342]]
  ```

  whereas

  ```nix
  memcache = {
    local = "...";
  }
  ```
  which must be transformed to
  ```php
  ['memcache.local' => '...']
  ```

An implementation of that will have to decide on a case-by-case base when to rewrite nested attribute-sets into key-value associations with dotted keys and when it shouldn't.

This is not only error-prone and will increase the complexity of `services.nextcloud` even more, it'll also significantly slow down each Nextcloud update because you'll have to check for changes in config-options not only in Nextcloud itself, but also in each app, at least in the ones we've packaged here (if we don't it'll be horribly inconsistent).
