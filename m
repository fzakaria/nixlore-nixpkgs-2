From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=E2=80=9Cdo_not_know_how_to_unpack_source_archive=E2=80=9D_when?= =?utf-8?q?_trying_to_overlay_python_package_(numpy).?=
Date: Mon, 16 Jan 2023 12:02:38 +0000
Message-ID: <211083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211083
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to use overlay on top of numpy to change its version to an older one. Not very old versions (1.23.0) work without problems. Version 1.19.4 gives an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1) shell.nix file:
```nix
with (import <nixpkgs> {}); let
  packageOverrides = self: super: {
    numpy = super.numpy.overrideAttrs (oldAttrs: rec {
      pname = "numpy";
      version = "1.19.4";
      doCheck = false;
      src = super.fetchPypi {
        inherit pname version;
        extension = "zip";
        sha256 = "sha256-FB7DozAKuJx/Kwd1KJlU0ZPMjttiHqBfmducsYFTBRI=";
      };
    });
  };

  python3-overriden = python3.override {
    inherit packageOverrides;
  };

  python-ml = python-packages:
    with python-packages; [
      numpy
    ];
  python-ml-shell = python3-overriden.withPackages python-ml;
in
  mkShell {
    buildInputs = [
      python-ml-shell
    ];
  }
```
2) Switch to nix-shell
nix-shell shell.nix #fails with error

### Expected behavior
Working nix-shell with numpy 1.19.4

### Screenshots
![image](https://user-images.githubusercontent.com/19364873/212672939-e2206637-3169-4a4d-a573-3d3ff461f45d.png)

### Additional context

### Notify maintainers
@FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230114.a83ed85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(denis): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211083
