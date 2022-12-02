From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document `mkOrder` and friends
Date: Fri, 02 Dec 2022 13:12:09 +0000
Message-ID: <204103.rc1038130227@nixpkgs.nixlore.dev>
In-Reply-To: <204103.patch.e8927c46b869@nixpkgs.nixlore.dev>
References: <204103@nixpkgs.nixlore.dev> <204103.patch.e8927c46b869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204103#discussion_r1038130227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -887,10 +887,13 @@ rec {
> [...]
>    mkOptionDefault = mkOverride 1500; # priority of option defaults
>    mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
> +  defaultOverridePriority = 100;
>    mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce
>    mkForce = mkOverride 50;
>    mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
>  
> +  defaultPriority = lib.warn "lib.modules.defaultPriority is deprecated, please use lib.modules.defaultOverridePriority instead." defaultOverridePriority;

We should only warn after the new solution is available in all current releases.
Otherwise we cause third party modules to break user code, and then require them to implement silly conditionals to fix that.

```suggestion
  defaultPriority = lib.warnIf (lib.isInOldestRelease 2305) "lib.modules.defaultPriority is deprecated, please use lib.modules.defaultOverridePriority instead." defaultOverridePriority;
```
