From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lilypond build may need FONTCONFIG configuration
Date: Sat, 07 Jan 2023 18:13:03 +0000
Message-ID: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lilypond may need FONTCONFIG adjustments in build (macOS)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create `foo.ly`
2. `lilypond foo.ly`

I get

    % lilypond foo.ly
    GNU LilyPond 2.22.2
    Fontconfig error: Cannot load default config file: No such file: (null)
    Fontconfig error: Cannot load default config file: No such file: (null)
    Segmentation fault: 11

The issue appears to be that there is no `/etc/fonts` on macOS, which upsets fontconfig terribly.

### Expected behavior
No crash

### Screenshots
n/a

### Additional context
In the context of a [discussion about a similar issue in ImageMagick](https://discourse.nixos.org/t/imagemagicks-convert-command-fails-due-to-fontconfig-error/20518/5), there is a suggestion that

    # Fontconfig error: Cannot load default config file
    FONTCONFIG_FILE = makeFontsConf {
      fontDirectories = [ freefont_ttf ];
    };

will help, in the appropriate `.nix` file, and that a workaround is

    % export FONTCONFIG_FILE=$(nix-build -E 'let pkgs = import <nixpkgs> { }; in pkgs.makeFontsConf { fontDirectories = [ pkgs.freefont_ttf ]; }')

The latter does indeed work for me, which suggests that the resolution might be similar.  However my nix-fu is very shaky, and I can't claim to fully understand the suggestion I'm here passing on (it looks plausible!, but who am I to say?).

### Notify maintainers

@marcweber @yurrriq (based on contents of `pkgs/misc/lilypond/default.nix` – correct?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
     - system: `"x86_64-darwin"`
     - host os: `Darwin 22.2.0, macOS 10.16`
     - multi-user?: `no`
     - sandbox: `no`
     - version: `nix-env (Nix) 2.12.0`
     - channels(norman): `"nixpkgs"`
     - nixpkgs: `/Users/norman/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209525
