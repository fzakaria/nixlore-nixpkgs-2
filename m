From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Sun, 27 Mar 2022 08:58:11 +0000
Message-ID: <160343.c1079885792@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1079885792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a GLib bug, opened https://gitlab.gnome.org/GNOME/glib/-/issues/2625. Can someone on Darwin reproduce this with `nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6de161729c81dc98e844793cc9c8fda29d5ef62a.tar.gz darwin-atomic-test.nix` with the following file?
```
let
  pkgs = import <nixpkgs> { };

  testSrc = pkgs.writeText "test.c" ''
    #include <glib.h>

    int main() {
        g_warning_once("attribute 'clip-path' given as CSS");

        return 0;
    }
  '';
in pkgs.runCommand "glib-collate-test" {
    buildInputs = with pkgs; [
      pkg-config
      glib
      clang
    ];
  } ''
    mkdir -p $out

    clang \
      $(pkg-config --cflags glib-2.0 gmodule-2.0) \
      $(pkg-config --libs glib-2.0 gmodule-2.0) \
      "${testSrc}" -o "$out/test"
  ''
```
