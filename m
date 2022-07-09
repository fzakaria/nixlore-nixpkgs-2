From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 22.05 (rev 71d7a4c037) VirtualBox 6.1.34 fails to bulid on hardened kernel
Date: Sat, 09 Jul 2022 17:16:54 +0000
Message-ID: <180877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180877
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Rebuild NixOS 22.05 (71d7a4c037) with the below configuration:

`nixpkgs` flake lock
``` json
    "nixpkgs": {
      "locked": {
        "lastModified": 1657296039,
        "narHash": "sha256-Ghh39+aS+pw5sTP/ZO8VIKE6sBhMadDaQZtf+3yu4Vc=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "71d7a4c037dc4f3e98d5c4a81b941933cf5bf675",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-22.05",
        "repo": "nixpkgs",
        "type": "github"
      }

```
relevant NixOS configuration
``` nix
{ ... } : 
{  
    boot.kernelPackages = pkgs.linuxPackages_hardened; # currently 5.15.47
    virtualisation.virtualbox.host.enable = true;
}
```
### Build log

https://gist.github.com/stefano-m/353ab3e930673492221952c37a94153c

The relevant bit is
```
The failing command:
$(QUIET)$(REDIRECT) -wo $@ -- $(SED) -f $< $(filter %.h,$^)
kmk: *** Deleting file '/build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h'
kBuild: Generating /build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h
kmk: *** [/build/VirtualBox-6.1.34/src/VBox/Runtime/Makefile.kmk:3685: /build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h] Segmentation fault

```
### Additional context
N/A

### Notify maintainers

@svanderburg
@Yarny0 (re #177413 and related)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47-hardened1, NixOS, 22.05 (Quokka), 22.05.20220617.d17a56d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/4syzn98z4wb6mmvvfz6281s6z9p1nr3c-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180877
