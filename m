From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Thu, 13 Oct 2022 21:04:46 +0000
Message-ID: <195511.rc995121579@nixpkgs.nixlore.dev>
In-Reply-To: <195511.patch.eb45cd51087f@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.patch.eb45cd51087f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r995121579
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -353,7 +376,7 @@ in
>              "$out/configuration.nix"
>          '';
>  
> -    system.build.toplevel = system;
> +    system.build.toplevel = if config.system.includeBuildDependencies then systemWithBuildDeps else system;

By wrapping the original system derivation, you may cause subtle changes, such as symlinks instead of files, or subtly broken self references that refer to the system without the build references.
If instead of wrapping, we override it, we can avoid such issues.
We can even make that work with the limitation that `closureInfo`, or even the underlying `exportReferencesGraph` feature will not let us use the reference graph of the derivation that requests the graph. 
For example, it could look like this:

```
system = mkDerivation {
  ...
  if [[ -n "''${buildClosureInfo:-}" ]]; then
    ln -s $buildClosureInfo $out/build-closure-info
  fi
  ...
};
...
system.build.toplevel = system.overrideAttrs(oldAttrs: { buildClosureInfo = pkgs.closureInfo { rootPaths = [ system.drvPath ]; } });
```

So here we still have some deception, but here only the input to `closureInfo` is affected, and we can be confident that the build closures for `system` and `system.overrideAttrs ...` are equivalent.
