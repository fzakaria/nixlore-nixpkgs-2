From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When installing xetex (in TeXLive) the font cache is not initialized properly
Date: Thu, 15 Oct 2020 20:17:51 +0000
Message-ID: <100086.c709567631@nixpkgs.nixlore.dev>
In-Reply-To: <100086@nixpkgs.nixlore.dev>
References: <100086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100086#issuecomment-709567631
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 this is most amusing and has saved my day!

For the context, I'm using `nix` to build a LaTeX project, so I had a `default.nix` file with `mkDerivation` which would just produce a `pdf` file. I found a `makeFontsConf` function in `nixpkgs`, so the final modification required was:

```nix
# ...
let
  myTexlive = with pkgs.texlive; (
    combine { /* ... */ }
  );
  fontsConf = pkgs.makeFontsConf {
    fontDirectories = [ 
      "${myTexlive}/share/texmf/"
    ];
  };
in
{
  myPdf = stdenv.mkDerivation {
    # ...
    buildInputs = [ myTexlive ];
    FONTCONFIG_FILE = fontsConf; # this sets an environment variable visible in buildPhase
    # ...
    };
}

```
