From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule doesn't propagate buildInputs
Date: Wed, 29 Jun 2022 09:25:35 +0000
Message-ID: <179550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179550
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to build a go application with `buildGoModule` that wraps around a binary. So when building the package I am passing the pkg with the binary as part of `buildInputs`, however, when the package is built the binary isn't made available. For instance:

``` nix
            backup-job = pkgs.buildGoModule.override { go = pkgs.go_1_18; } rec {
              pname = "backup-job";
              version = nixpkgs.lib.fileContents ./backup-job/VERSION;

              src = ./.;

              vendorSha256 = null;

              buildInputs = with pkgs; [ postgresql_13 ];

              doCheck = false;

              subPackages = [ "backup-job" ];
            };
```

Will compile the program correctly but won't make postgres binaries avaialble.

Looking at buildGoModule and buildGoPackage looks like it might have been an oversight. BuildGoModule doesn't do anything with the argument `buildInputs`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L5
(there is no other occurrence of buildInputs in that file)

while `buildGoPackage` does:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L88

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build a go app with buildGoModule passing buildInputs

### Expected behavior

Packages/Binaries in `buildInputs` should be available to the go program.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@NickCao @zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(dbarroso): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/dbarroso/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179550
