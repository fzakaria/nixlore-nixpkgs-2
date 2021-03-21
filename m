From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Sun, 21 Mar 2021 09:54:25 +0000
Message-ID: <116367.rc598252394@nixpkgs.nixlore.dev>
In-Reply-To: <116367.patch.02202fa90113@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.patch.02202fa90113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r598252394
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -69,12 +69,13 @@ with pkgs;
>                recursivePthLoader
>              ;
>            };
> +          aliases = self: super: lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib);

Since you changed the aliases file to take two arguments, you need to call it with `self` and `super` now.

```suggestion
          aliases = self: super:
            lib.optionalAttrs (config.allowAliases or true)
              (import ../../../top-level/python-aliases.nix lib self super);
```
