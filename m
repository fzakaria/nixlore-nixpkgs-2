From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: module fod wants different hashes
Date: Mon, 12 Dec 2022 21:48:22 +0000
Message-ID: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have somehow managed to craft a `go.{mod,sum}` (and `buildGoModule`) that wants different hashes for `x86_64-linux` and `x86_64-darwin`, unsure about other platforms. currently the embedded archive works on `x86_64-linux`.

### Steps To Reproduce
Steps to reproduce the behavior:
0. on `x86_64-darwin`
1. tar xf [controller-flake.tar.gz](https://github.com/NixOS/nixpkgs/files/10212132/controller-flake.tar.gz)
```nix
{
  outputs = {nixpkgs, ...}: {
    packages.${system}.default = nixpkgs.legacyPackages.${system}.buildGoModule {
      pname = "paas-k8s-controller";
      version = "latest";
      src = ./.;
      vendorHash = "";
      proxyVendor = true;
    };
  };
}
```
3. cd app.paas-k8s-controller/
4. nix build

### Actual behavior
```
error: hash mismatch in fixed-output derivation '/nix/store/a01j8rnh59jh4bq0ncxfq8n205m97w9i-paas-k8s-controller-latest-go-modules.drv':
         specified: sha256-GUmClldvOyqEiTl8yp3ERFDJ8BP/mDkIABmpwdkVLlg=
            got:    sha256-ibK7FgXNMPZa+F/Um2lG9pjaxoOMaJ6H5/qsVtoLgqM=
error: 1 dependencies of derivation '/nix/store/8av1pg59ypjx95vqz48fjhcfhn3ph5dq-paas-k8s-controller-latest.drv' failed to build
```
### Additional context
while we are using `proxyVendor = true;`, and this is not the default, I was of the impression that feature derived consistent hashes across platforms. also, while my `x86_64-darwin` system does use a case insensitive filesystem, I thought /nix/store did not, and I know that go modules are all lowercase, as they use `!wo!rd!s` to represent `WoRdS` internally.

### Notify maintainers
@c00w @kalbasit @mic92 @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@x86_64-darwin:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/x070biyjfvlvkf7qpypmfspxzy9a3y3n-source`

[user@x86_64-linux:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1026-aws, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205842
