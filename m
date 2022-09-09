From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: Could we enable the imap extension on darwin by default?
Date: Fri, 09 Sep 2022 17:41:19 +0000
Message-ID: <190514.c1242276154@nixpkgs.nixlore.dev>
In-Reply-To: <190514@nixpkgs.nixlore.dev>
References: <190514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190514#issuecomment-1242276154
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `imap` extension is a core PHP extension and therefore, it is already available.

On my side, I succeeded to test with my own project (loophp/nix-shell) by doing:

1. Create a random `composer.json` file containing: `"ext-imap": "*"` in `require` or `require-dev`.
2. Run: `nix shell github:loophp/nix-shell#php81 --impure` in the same directory
3. `php -m`

The thing is that `imap` is not [enabled by default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/8.1.nix#L24) in NixOS, if you want to enable it, you have to add it explicitly.

The syntax to use is:

```nix
environment.systemPackages = [
  (pkgs.php.buildEnv {
    extensions = ({ enabled, all }: enabled ++ (with all; [
      imap
    ]));
  })
```

Hope this helps.
