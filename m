From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark: Cannot compile plugins due to incorrect PACKAGE_PREFIX_DIR in WiresharkConfig.cmake
Date: Thu, 16 Feb 2023 21:34:38 +0000
Message-ID: <216698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216698
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In trying to build a plugin against wireshark I am seeing the following in WiresharkConfig.cmake:
```cmake

[jkolb@nixos:~/ara/mrak-robot-2/nix/nixpkgs-overlay/packages]$ cat /nix/store/v58pkmvj1rl6m7cz6asy70h3rhbcnjcd-wireshark-qt-3.4.7-dev/lib/wireshark/cmake/WiresharkConfig.cmake 
set(Wireshark_MAJOR_VERSION 3)
set(Wireshark_MINOR_VERSION 4)
set(Wireshark_PATCH_VERSION 7)
set(Wireshark_VERSION "3.4.7")

set(Wireshark_PLUGINS_ENABLED 1)


####### Expanded from @PACKAGE_INIT@ by configure_package_config_file() #######
####### Any changes to this file will be overwritten by the next CMake run ####
####### The input file was WiresharkConfig.cmake.in                            ########

get_filename_component(PACKAGE_PREFIX_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../" ABSOLUTE)

# ... Further down the file:

if(Wireshark_PLUGINS_ENABLED)
    set_and_check(Wireshark_PLUGIN_INSTALL_DIR "${PACKAGE_PREFIX_DIR}/lib/wireshark/plugins/3.4")
endif()
```
This points to the `wireshark.dev` package and not `wireshark` so the path is not found.

### Steps To Reproduce
Steps to reproduce the behavior:
I'm using this derivation:
```nix
wireshark-plugin = stdenv.mkDerivation {
    pname = "jaustoolset-wireshark";
    version = "2.0";

    src = fetchFromGitHub {
      owner = "jaustoolset";
      repo = "jaustoolset";
      rev = "d0944394ac12068169d643dd13d5ca017e5aa78d";
      sha256 = "2jzvsIbAkJvgb9SiOnb7gbdpCqDHNOhJeEC2XntkMvg=";
  };

    patches = [
      (fetchpatch {
        url = "https://github.com/jaustoolset/jaustoolset/pull/88.patch";
        sha256 = "0vdj1cb9l17rrgppv14y5jbdybfvry3rmrxk0lm77hwn70br3qvl";
      })
    ];

    postPatch = ''
      cd wiresharkPlugin/packet-jaus/src/Wireshark-3.2.x
    '';

    nativeBuildInputs = [ cmake ];
    buildInputs = [ libxml2 wireshark ];
  };

```
### Notify maintainers

@bjornfor
@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.92, NixOS, 23.05 (Stoat), 23.05.20230207.fab0908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216698
