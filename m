From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: omnisharp can't find libhostfxr.so
Date: Thu, 31 Mar 2022 08:59:22 +0000
Message-ID: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`omnisharp` complains that it can't find`libhostfxr.so`.
```console
❯ omnisharp
A fatal error occurred. The required library libhostfxr.so could not be found.
If this is a self-contained application, that library should exist in [/nix/store/05kjphpaj0wbiss2xpip4nlpwrps7r3q-omnisharp-roslyn-1.38.1/src/].
If this is a framework-dependent application, install the runtime in the global location [/usr/share/dotnet] or use the DOTNET_ROOT environment variable to specify the runtime location or register the runtime location in [/etc/dotnet].

The .NET runtime can be found at:
  - https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=nixos-x64&apphost_version=6.0.3
❯ echo $DOTNET_ROOT
/nix/store/awy23dg72sxnwy5x2jw67axm9xfibkfz-dotnet-core-combined
```

### Steps To Reproduce
Install `omnisharp-roslyn` & try to start it.

### Expected behavior
`omnisharp` should work without throwing an error, at least when `DOTNET_ROOT` is set.

### Notify maintainers
@tesq0 @ericdallo @corngood

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  /nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev
copying path '/nix/store/5c9ixzdc3yr5yknb9axn2adagpi13m1n-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05.20220330.710fed5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - nixpkgs: `/nix/store/g1562lf0ibiwj5d2ahz2prxy6dsxim7r-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166543
