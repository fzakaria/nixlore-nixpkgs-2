From: "kulabun" <kulabun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Tue, 25 Oct 2022 07:22:17 +0000
Message-ID: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682
X-GitHub-Login: kulabun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[update_installed_exts.sh](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh) is a script for VSCode extensions update. It works great except of the fact that it generates incorrect hashes.
Script downloads a version with tag latest, extract its version and calculate its hash. When nix attempts to download it then, it downloads not the latest tag, but a tag based on the extracted version. They are not guaranteed to be the same.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run update_installed_exts.sh
``` 
> wget  https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
> ./update_installed_exts.sh
...
  {
    name = "terraform";
    publisher = "hashicorp";
    version = "2.24.3";
    sha256 = "0mrsbpwyq120d402yi5zxz16xnca2wjq6ya7csvmaxs833vv41jc";
  }
...
```
2. Now download both the latest version and 2.24.3.
```
> wget https://hashicorp.gallery.vsassets.io/_apis/public/gallery/publisher/hashicorp/extension/terraform/latest/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage -O latest
> wget https://hashicorp.gallery.vsassets.io/_apis/public/gallery/publisher/hashicorp/extension/terraform/2.24.3/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage -O 2-24-3
```
3. Both of them have different hashes.
```
> nix-hash --flat --base32 --type sha256 latest 2-24-3  
0mrsbpwyq120d402yi5zxz16xnca2wjq6ya7csvmaxs833vv41jc
0rcx5cfbm2xq8sarxvh01n3jcy0jr10d2ahpgk0jinjczflpcysj
```
4. When I try to rebuild my environment, I predictably get an error:
```
error: hash mismatch in fixed-output derivation '/nix/store/mdis1yca274r1mz8zma84svgaisriqrf-hashicorp-terraform.zip.drv':
         specified: sha256-TAay9xhId1W3Zkd5gyUXitluwu+/RC8AaUAE7PldOlc=
            got:    sha256-Unt2qftM2ijBfBcq0UDIEngmhw0A7p6VRriLuhwrnWU=
```
5. I tried to fix this hash and immediately get the same problem for two other packages packages.

### Expected behavior
The script have to generate a hash for the same version it provides in outputs.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bzkj7bl9ii8zxsf8n08ra5vrqa4zja62-nix-info
copying path '/nix/store/bzkj7bl9ii8zxsf8n08ra5vrqa4zja62-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221023.471d921`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(konstantin): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197682
