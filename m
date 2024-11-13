From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Replace package without rebuilding world
Date: Wed, 13 Nov 2024 12:27:16 +0000
Message-ID: <132749.c2473471349@nixpkgs.nixlore.dev>
In-Reply-To: <132749@nixpkgs.nixlore.dev>
References: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749#issuecomment-2473471349
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: 

This is already possible, and the "right" way to do this with latest unstable is either:
 - [`pkgs.replaceDependencies`](https://github.com/hsjobeki/nixpkgs/blob/migrate-doc-comments/pkgs/build-support/replace-dependencies.nix#L35:C1) for individual packages (Not what the OP/reporter wants tho)
 - [`system.replaceDependencies.replacements`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=system.replaceDependencies) for system-wide changes on NixOS, e.g.:
```nix
system.replaceDependencies.replacements = with pkgs; [
  {
    oldDependency = kdePackages.kwin.out;
    newDependency = kwin-patched.out;
  }
];
```
- Or, on `nixos-24.05`, use the deprecated `system.replaceRuntimeDependencies`:
```nix
system.replaceRuntimeDependencies = with pkgs; [
  {
    original = kdePackages.kwin.out;
    replacement = kwin-patched.out;
  }
];
```

Both seem to work even without `--impure`

Should this issue be closed?
