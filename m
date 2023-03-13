From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: solution-level --output option no longer valid for build-related commands
Date: Mon, 13 Mar 2023 13:11:55 +0000
Message-ID: <220985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220985
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Current implementation of build hooks for `buildDotnetModule` is emitting warning `NETSDK1194` due to the breaking change in sdk (https://github.com/dotnet/sdk/pull/29065 and [docs](https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/7.0/solution-level-output-no-longer-valid))

### Steps To Reproduce
Solution has to contain multiple projects with `<IsPackable>true</IsPackable>` and at least one of them must reference another project from the same solution
Steps to reproduce the behavior:
1. `git clone https://github.com/anpin/buildDotnetModuleReporduce`
2. `nix build && nix log` to to observe NETSDK1194
3. Go to `flake.nix` and `uncomment nixpkgs.url`
4. Run `nix build && nix log` again to see warning gone

### Expected behavior
No warnings

### Additional context
The docs above are mentioning some ways to mitigate the issue such as `dotnet build --property:OutputPath=DESIRED_PATH` or  `dotnet pack --property:PackageOutputPath=DESIRED_PATH`, but they were failing builds of some existing packages, so I had to change it to  `dotnet build --p:OutputPath=DESIRED_PATH` or  `dotnet pack --p:PackageOutputPath=DESIRED_PATH`

### Notify maintainers

@IvarWithoutBones @corngood  @mdarocha  @epetousis @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05.20230304.3c5319a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220985
