From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 20:44:19 +0000
Message-ID: <105709.rc554470793@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc554436701@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc554436701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554470793
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      sha256 = "14cgv34vz5ljkcms6nrv19vqws2hs8bgjgffk5q03cbxnm2jxv5s";
> +    };
> +
> +    passthru.rev = src.rev;
> +  });
> +in
> +
> +stdenv.mkDerivation rec {

Like this:
 ```nix
( yosys.overrideAttrs (oldAttrs: rec {
  inherit plugins;

  pname   = "symbiflow-yosys";
  version = "0.9+2406";

  src = fetchFromGitHub {
    owner  = "SymbiFlow";
    repo   = "yosys";
    rev    = "d8b2d1a2b1a93057678cf49bb8f0329f191faba1";
    sha256 = "1w8jnqzabvzixjllhb6ak2n2gmjvsn6qd996i7z70bsq5rgdkq9g";
  };

  postInstall = oldAttrs.postInstall + ''
  
    mkdir -p $out/share/yosys/plugins
    for plugin in $plugins; do
        ln -sfv $plugin/share/yosys/plugins/* $out/share/yosys/plugins/
    done
  '';

  preBuild = builtins.replaceStrings [ oldAttrs.version ] [ version ] oldAttrs.preBuild;
})).override {
  abc-verifier = localAbc-verifier;
}
```
