From: "plzfgme" <plzfgme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: How to use fhs with overrideAttrs
Date: Mon, 04 Sep 2023 15:07:35 +0000
Message-ID: <253276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253276
X-GitHub-Login: plzfgme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to install vscode-insider with fhs support and I have this in my home-manager config:

```nix
programs.vscode = {
    enable = true;
    package = ((pkgs.vscode.override { isInsiders = true; }).overrideAttrs (oldAttrs: rec {
      src = (builtins.fetchTarball {
          url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
          sha256 = "sha256:15sw062w8k1l4xypz76v0msyps5j3pas2fal63l9024ggy3mcccq";
        });
      version = "latest";

      buildInputs = oldAttrs.buildInputs ++ [ pkgs.krb5 ];
    })).fhs;
  };
```

but when I run `home-manager switch`, it outputs:

```
error: builder for '/nix/store/q3srhx3z1w86w9pfsj768ay4j6c1gnna-vscode-1.78.2.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/bam93mbc9hpvj371hiw6v31nz03dy68g-VSCode_1.78.2_linux-x64.tar.gz
       > source root is VSCode-linux-x64
       > setting SOURCE_DATE_EPOCH to timestamp 1683730039 of file VSCode-linux-x64/resources/app/node_modules.asar
       > patching sources
       > glibPreInstallPhase
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing
       > sed: can't read /nix/store/fj448ly8a354wl98jr3n5wawis1psh54-vscode-1.78.2/bin/code-insiders: No such file or directory
       For full logs, run 'nix log /nix/store/q3srhx3z1w86w9pfsj768ay4j6c1gnna-vscode-1.78.2.drv'.
error: 1 dependencies of derivation '/nix/store/v1ylnkfdqv88c0vkg8hrf1s8xw8jpiwf-code-insiders.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxccd442jf6bd2x9n9sswx8060diyrad-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xx2l33n1vdv407jhqcf2q1hgi622bfn8-home-manager-generation.drv' failed to build
```

It seems that my override attr `src` is ignored.

Remove the `.fhs`, it work correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253276
