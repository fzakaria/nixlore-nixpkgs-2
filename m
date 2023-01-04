From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Wed, 04 Jan 2023 07:46:53 +0000
Message-ID: <208940.c1370580367@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1370580367
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a flake that manages to build (see below). When actually running, it expects the fonts to be in a particular location in the home folder, I haven't found a workaround for that yet. I'll open a PR once I can run it from this flake.

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-22.11";
  outputs = inputs:
    let
      system = "x86_64-linux";
      LaGUI = { stdenv, cmake, glew, freetype, libX11, libXi, libXcursor }: stdenv.mkDerivation {
        pname = "LaGUI";
        version = "5.0.0";
        src = builtins.fetchGit {
          url = "http://wellobserve.com/repositories/chengdulittlea/LaGUI.git";
          ref = "master";
          rev = "39b4062c583bfcd8e3157bd8077e7fddc52d8830";
        };
        nativeBuildInputs = [ cmake glew freetype libX11 libXi libXcursor ];
        buildPhase = ''
          export HOME=$TMP/tmphome
          mkdir build
          cd build
          cmake ..
          cd ..
          make
        '';
        postInstall = ''
          mv $HOME/.local/share $out
        '';
      };
      OurPaint = { stdenv, cmake, LaGUI, libGL, libX11, freetype, glew, lcms2, libXfixes, libXi, libXcursor }: stdenv.mkDerivation {
        pname = "OurPaint";
        version = "0.1";
        src = builtins.fetchGit {
          url = "http://wellobserve.com/repositories/chengdulittlea/OurPaint.git";
          ref = "master";
          rev = "e4cd5e734f289cd72a6fb95ea1a51d27e7f5157d";
        };
        nativeBuildInputs = [ cmake LaGUI libGL libX11 freetype glew lcms2 libXfixes libXi libXcursor ];
        buildPhase = ''
          mkdir build
          cd build
          cmake ..
          cd ..
          make
        '';
        installPhase = ''
          mkdir -p $out/bin
          mv OurPaint $out/bin/
        '';
      };
      overlay = final: prev: {
        OurPaint = final.callPackage OurPaint { };
        LaGUI = final.callPackage LaGUI { };
      };
    in
    {
      inherit overlay;
      packages.${system} =
        let
          pkgs = import inputs.nixpkgs {
            inherit system;
            overlays = [ overlay ];
          };
        in
        {
          inherit (pkgs) OurPaint LaGUI;
          default = pkgs.OurPaint;
        };
    };
}
```
