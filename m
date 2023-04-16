From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 21:10:40 +0000
Message-ID: <226355.c1510488966@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510488966
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like gnome-session is just a script, the program is in libexec:

```nix
  nixpkgs.overlays = [
    (final: prev:
      let
        valgrind = prev.valgrind.overrideAttrs (attrs: {
          patches = attrs.patches ++ [
            (prev.fetchurl {
              url = "https://github.com/jtojnar/nixpkgs/raw/4fc9bb0d8cfad756eb929acd3be92a7019f8ef97/pkgs/development/tools/analysis/valgrind/Support-NIX_DEBUG_INFO_DIRS.patch";
              hash = "sha256-kd7azMA00Kd+f8RWPYAS2bMEXB6xlhwL2yeTqDaAiQ8=";
            })
          ];
        });
      in {
      gnome = prev.gnome.overrideScope' (gfinal: gprev: {
        gnome-session = gprev.gnome-session.overrideAttrs (attrs: {
          preFixup = ''
            # Also replaces the wrapper creation from original preFixup
            substituteInPlace "$out/bin/gnome-session" \
              --replace "$out/libexec/gnome-session-binary" "${prev.coreutils}/bin/env XDG_DATA_DIRS=$out/share:$GSETTINGS_SCHEMAS_PATH:${gprev.gnome-shell}/share:\$XDG_DATA_DIRS XDG_CONFIG_DIRS=${gprev.gnome-settings-daemon}/etc/xdg:\$XDG_CONFIG_DIRS NIX_DEBUG_INFO_DIRS=$debug/lib/debug:${prev.glib.debug}/lib/debug ${valgrind}/bin/valgrind --leak-check=full --error-exitcode=1 $out/libexec/gnome-session-binary"
          '';
        });
      });
    })
  ];
```

**Edit:** Fixed one more time.
