From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Mon, 01 May 2023 15:38:34 +0000
Message-ID: <209525.c1529846473@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1529846473
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooookay.  I've unpacked a zip of the current nixpkgs repository, made the changes, and

    $ ls
    CONTRIBUTING.md		doc/			nixos/
    COPYING			flake.nix		pkgs/
    README.md		lib/
    default.nix		maintainers/
    $ nix --extra-experimental-features nix-command shell --extra-experimental-features flakes '.#lilypond'
    error: attempt to call something which is not a function but a list
    
           at /nix/store/3d0g3iqrhiw691hkbsp1nx56qwqlxcp7-source/pkgs/misc/lilypond/default.nix:67:21:
    
               66|
               67|   FONTCONFIG_FILE = lib.optional stdenv.isDarwin makeFontsConf {
                 |                     ^
               68|     fontDirectories = [ freefont_ttf ];
    (use '--show-trace' to show detailed location information)

    $ tail pkgs/misc/lilypond/default.nix 
        homepage = "http://lilypond.org/";
        license = licenses.gpl3;
        maintainers = with maintainers; [ marcweber yurrriq ];
        platforms = platforms.all;
      };
    
      FONTCONFIG_FILE = lib.optional stdenv.isDarwin makeFontsConf {
        fontDirectories = [ freefont_ttf ];
      };
    }

So we're not there yet.
