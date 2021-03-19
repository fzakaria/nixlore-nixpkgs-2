From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Fri, 19 Mar 2021 10:41:22 +0000
Message-ID: <116367.rc597571703@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc597363167@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc597363167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r597571703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -69,12 +69,13 @@ with pkgs;
>                recursivePthLoader
>              ;
>            };
> +          aliases = self: super: lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib super) { };

Should be `lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib super);`
