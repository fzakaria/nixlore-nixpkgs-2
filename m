From: "cueaz" <cueaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Fri, 03 Jan 2025 20:32:59 +0000
Message-ID: <209525.c2569781285@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-2569781285
X-GitHub-Login: cueaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried using lilypond unstable (>=2.25.5)? This version fixes a issue where lilypond unintentionally affects fontconfig by setting XDG_CACHE_HOME. I haven't tried it yet, but it looks promising.

https://github.com/lilypond/lilypond/commit/ff304e3b8bd477fb37a20726ecc62e172a716e23

Another solution can be manually configuring fonts.conf to prevent fontconfig from being influenced by XDG_CACHE_HOME. I managed to fix "no writable cache directories" issue in this way.
```nix
...
  packageOverrides = pkgs:
    with pkgs; rec {
      ...
      lilyFontsConf = writeText "fonts.conf" ''
        <?xml version='1.0'?>
        <!DOCTYPE fontconfig SYSTEM 'urn:fontconfig:fonts.dtd'>
        <fontconfig>
          <dir>${dejavu_fonts.minimal}</dir>
          <!-- <cachedir prefix="xdg">fontconfig</cachedir> -->
          <cachedir>~/.cache/fontconfig</cachedir>
        </fontconfig>
      '';
      lilypond = pkgs.lilypond.overrideAttrs (oldAttrs: {
        postInstall = ''
          for f in "$out/bin/"*; do
              # Override default argv[0] setting so LilyPond can find
              # its Scheme libraries.
              wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
                               --set PATH "${ghostscript}/bin" \
                               --set FONTCONFIG_FILE "${lilyFontsConf}" \
                               --argv0 "$f"
          done
        '';
      });
      ...
    }
...
```
