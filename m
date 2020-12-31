From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 16:06:13 +0000
Message-ID: <107892.c752995524@nixpkgs.nixlore.dev>
In-Reply-To: <107892@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#issuecomment-752995524
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been under the impression that this:

    { stdenv, lib, fetchFromGitHub, libX11, libXft, freetype, patches ? [ ],
      extraLibs ? [ ] }:
    
    stdenv.mkDerivation rec {
      # (...)
    
      buildInputs = [ libX11 libXft freetype ] ++ extraLibs;
    
      # (...)
    
    }

would be sufficient, but if I do that and modify my `~/.config/nixpkgs/nix` to this:

    {
      packageOverrides = pkgs: rec {
        herbe = pkgs.herbe.overrideAttrs (attrs: {
          patches = attrs.patches ++ [ /home/wishfort36/21.diff ];
          extraLibs = with pkgs; [ xorg.libXrandr ];
    #      buildInputs = attrs.buildInputs ++ [ pkgs.xorg.libXrandr ];
        });
      };
    }


then compilation fails, complaining that it can't "find" the xrandr header file, as if `libXrandr` isn't present. It compiles fine if i comment out the `extraLibs` line and uncomment the `buildInputs` line. Might you know why? I'm at a loss.
