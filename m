From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 01:14:52 +0000
Message-ID: <108625.rc553054420@nixpkgs.nixlore.dev>
In-Reply-To: <108625.rc553031974@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.rc553031974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553054420
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -92,12 +119,20 @@ in {
> [...]
> +        ; Will be applied in "[redshift]" section
> +        elevation-high=3
> +        elevation-low=-6
> +
> +        ; Using another section
> +        [randr]
> +        screen=0
> +      '';

Answering my question:

```
nix-repl> lib.generators.toINI {} { foo = { bar = "qux"; }; foo = { baz = "quux"; }; }  
"[foo]\nbar=qux\nbaz=quux\n"
nix-repl> lib.generators.toINI {} { foo = { bar = "qux"; }; foo = { bar = "quux"; baz = "quux"; }; }    
error: attribute 'bar' at (string):1:35 already defined at (string):1:59
```

So defining the same root key is fine, redefining a key is not. I think this is ok I guess, will work sufficiently fine for my purposes.

Since I don't think it makes too much sense to allow someone to ovewrite a option already defined in the module. If for some reason it is lacks in flexibility it is better to extend the option to make it fill its purpose.
