From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Sun, 21 Mar 2021 09:53:06 +0000
Message-ID: <116367.rc598252253@nixpkgs.nixlore.dev>
In-Reply-To: <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r598252253
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -0,0 +1,36 @@
> +lib: self: super:
> +
> +with self;
> +
> +let
> +  # Removing recurseForDerivation prevents derivations of aliased attribute
> +  # set to appear while listing all the packages available.
> +  removeRecurseForDerivations = alias: removeAttrs alias [ "recurseForDerivations" ];

The eval error was caused by this, sorry about that. Somehow blacked out and forgot that pythonPackages also contains functions and such.

```suggestion
  removeRecurseForDerivations = alias:
    if lib.isAttrs alias # removeAttrs throws in all other cases
    then builtins.removeAttrs alias [ "recurseForDerivations" ]
    else alias;
```
