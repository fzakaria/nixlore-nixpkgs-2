From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Mon, 03 Apr 2023 14:54:26 +0000
Message-ID: <177908.c1494477501@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1494477501
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully not adding to the noise. My current workflow is making a docker tar with nix, unpacking it, and turning it singularity. A bit of a hack, but it works?

```nix
        packages.docker = pkgs.dockerTools.buildNixShellImage {                                                                                                                                                                   
          name = "pre-sif-container";                                                                                                                                                                                                 
          tag = "latest";                                                                                                                                                                                                         
          drv = devShells.default;                                                                                                                                                                                                
        }; 
       packages.singularity = pkgs.stdenv.mkDerivation {                                                                                                                                                                                       
        name = "container.sif";  
        src = .;
        installPhase = '' 
                mkdir unpack
                tar xzvf ${packages.docker}/image.tgz -C unpack
                # Singularity can't handle .gz
                tar -C unpack/ -cvf layer.tar .
               # TODO: Allow for module of user defined nightly, opposed to using src
                singularity build $out Singularity.nightly
        '';                                                                                                                                                                                                                       
      };   
```

Singularity.nightly containing
```txt
Bootstrap:docker-archive
From:layer.tar
....
```

Big fan of using the Singularity file to define hooks etc..
