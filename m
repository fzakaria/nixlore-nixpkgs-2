From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: Build fails if overriding
Date: Sun, 02 Oct 2022 19:35:07 +0000
Message-ID: <194117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194117
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `github-runner.overrideAttrs ({ buildInputs ? [], ... }: { buildInputs = buildInputs ++ [ bashInteractive ]; })` in `nix repl`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0yazg03l5pyfxv521zjp4pnayw3kb4pr-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/j7gzfpc8py1zygprfkkmy6wjpczlpr29-dir-proj.patch
patching file src/dir.proj
Hunk #2 succeeded at 38 (offset 2 lines).
Hunk #3 succeeded at 82 (offset 2 lines).
applying patch /nix/store/jqyjzp0d0wpk4v2mshbxw2pzba9j97jc-host-context-dirs.patch
patching file src/Runner.Common/HostContext.cs
Hunk #1 succeeded at 238 (offset 18 lines).
applying patch /nix/store/6xgrk4bycx0llp4y8p8lk03cpnl3kxa6-use-get-directory-for-diag.patch
patching file src/Runner.Common/HostContext.cs
Hunk #1 succeeded at 112 (offset 3 lines).
Hunk #2 succeeded at 291 (offset 19 lines).
applying patch /nix/store/fxb9j8shn0ivscalfzr2hxjyy4rbc054-dont-install-systemd-service.patch
patching file src/Runner.Listener/Configuration/ConfigurationManager.cs
Hunk #1 succeeded at 347 (offset 27 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Package source with Name: nuget.org disabled successfully.
[?1h=  Determining projects to restore...
[39;49m[91m/nix/store/h9ngq6ww8vaxsfnvnphwaiyabykw0ykz-dotnet-sdk-6.0.401/sdk/6.0.401/NuGet.targets(132,5): error : Central Directory corrupt. [/tmp/nix-build-github-runner-2.296.2.drv-0/source/src/ActionsRunner.sln]
/nix/store/h9ngq6ww8vaxsfnvnphwaiyabykw0ykz-dotnet-sdk-6.0.401/sdk/6.0.401/NuGet.targets(132,5): error :   Invalid argument : '/nix/store/qzdjv76281ai9f6v3zzm4w6jhh3s6dfa-nuget-packages/runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl.4.3.0.nupkg' [/tmp/nix-build-github-runner-2.296.2.drv-0/source/src/ActionsRunner.sln]
[39;49m
```
### Additional context
I'm testing a workaround to the bug that nodejs is searched in 1.12 instead of 1.16 folder.

The expression I'm aiming for is `nix-repl> :u pkgs.github-runner.overrideAttrs ({ postInstall ? "", buildInputs ? [], ... }: { postInstall = postInstall + "ln -s ${nodejs-16_x} $out/externals/node12"; buildInputs = buildInputs ++ [ bashInteractive ]; })`.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102.1-microsoft-standard-WSL2, NixOS, 22.05 (Quokka), 22.05.20220913.d86a461`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194117
