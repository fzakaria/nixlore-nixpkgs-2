From: "BalderHolst" <BalderHolst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: Could not initialize GLX
Date: Sun, 17 Dec 2023 21:31:48 +0000
Message-ID: <169630.c1859290346@nixpkgs.nixlore.dev>
In-Reply-To: <169630@nixpkgs.nixlore.dev>
References: <169630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169630#issuecomment-1859290346
X-GitHub-Login: BalderHolst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, i'm having the same issue when trying install a different version of mathematica. I have tried a lot of things and `QT_XCB_GL_INTEGRATION=none` seems to work, but the application becomes quite grainy looking.

The `default.nix` file i am trying to build:
```nix
let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/tags/23.05.tar.gz") { };
in
pkgs.mathematica.override {
  source = pkgs.requireFile {
    name = "Mathematica_13.1.0_BNDL_LINUX.sh";
    # Get this hash via a command similar to this:
    # nix-store --query --hash \
    # $(nix store add-path Mathematica_XX.X.X_BNDL_LINUX.sh --name 'Mathematica_XX.X.X_BNDL_LINUX.sh')
    sha256 = "sha256:016638jwm9ipckh4pk3clagiv1a38ga96cg40sc90pwxqhkbp3rk";
    message = ''
      Your override for Mathematica includes a different src for the installer,
      and it is missing.
    '';
    hashMode = "recursive";
  };
}
```

I have added the file `Mathematica_13.1.0_BNDL_LINUX.sh` to the store at described by the command and it works, but i still get the same error message:
```console
[user@system:~]$ result/bin/mathematica
Qt issued a fatal error: Could not initialize GLX

Qt tried to load plugins from:
/nix/store/4cspdl0wha0sf2qlpw2hs7r1w0bsr7mq-mathematica-13.2.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/4cspdl0wha0sf2qlpw2hs7r1w0bsr7mq-mathematica-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/4cspdl0wha0sf2qlpw2hs7r1w0bsr7mq-mathematica-13.2.1/libexec/Mathematica
/nix/store/4cspdl0wha0sf2qlpw2hs7r1w0bsr7mq-mathematica-13.2.1/libexec/Mathematica/Executables/.mathematica-wrapped: line 154: 481640 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```

My system:
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
I am also running hyprland.

Thank you for your time!
