From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 12 Sep 2022 06:04:19 +0000
Message-ID: <186697.c1243259154@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1243259154
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `nix develop` command with the below `flake.nix` file placed in the same folder with `fix-deno-path.patch`.

flake.nix
```
{
  description = "Quarto test environment";
  inputs = {
    jupyterWith = {
      url = "github:tweag/jupyterWith";
    };
    nixpkgs.url = "nixpkgs/nixos-22.05";
    flake-utils = {
      url = github:numtide/flake-utils;
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs: with inputs; 
    flake-utils.lib.eachDefaultSystem (system: 
      let
        pkgs = import nixpkgs {
          system = system;
          overlays = nixpkgs.lib.attrValues jupyterWith.overlays;
        };
        iPython = pkgs.kernels.iPythonWith {
          name = "Python-env";
          packages = p: with p; [ sympy numpy ];
          ignoreCollisions = true;
        };
        jupyterEnvironment = pkgs.jupyterlabWith {
          kernels = [ iPython ];
        };
      in
      rec {
        packages.quarto = with builtins; with nixpkgs; with pkgs; stdenv.mkDerivation rec {
          pname = "quarto";
          version = "1.1.189";

          src = fetchurl {
            url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${version}/quarto-${version}-linux-amd64.tar.gz";
            sha256 = "1a3xsgqdccm4ky1xjnin1idpp8gsansskq37c00mrxz1raxn1mi7";
          };

          nativeBuildInputs = [
            makeWrapper
          ];

          patches = [
              ./fix-deno-path.patch
          ];

          preFixup = ''
            wrapProgram $out/bin/quarto \
              --prefix PATH : ${lib.makeBinPath [ deno ]} \
              --prefix QUARTO_PANDOC : ${lib.makeBinPath [ pandoc ]}/pandoc \
              --prefix QUARTO_ESBUILD : ${lib.makeBinPath [ esbuild ]}/esbuild \
              --prefix QUARTO_DART_SASS : ${lib.makeBinPath [ nodePackages.sass ]}/sass \
              --prefix QUARTO_R : ${lib.makeBinPath [ (rWrapper.override { packages = [ rPackages.rmarkdown ]; }) ]}/R
          '';

          installPhase = ''
            runHook preInstall

            mkdir -p $out/{bin,share}
            rm -r bin/tools
            mv bin/vendor/import_map.json bin
            rm -r bin/vendor
            
            mv bin/* $out/bin
            mv share/* $out/share

            runHook postInstall
          '';
        };

        devShells.default = pkgs.mkShell rec {
          packages = [
            jupyterEnvironment
            self.packages.${system}.quarto
          ];
        };
      }
    );
}
```
> I also still get the same error message. I just build the most current package and get
>
> ```
> └─> quarto check all
> 
> [✓] Checking Quarto installation......OK
>       Version: 1.0.38
>       Path: /nix/store/dwb7z32vr6d3r2mlfd3ynd6mly4y53hd-quarto-1.0.38/bin
> 
> [✓] Checking basic markdown render....OK
> 
> ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
> ```
>
> or
>
> ```
> └─> quarto check jupyter
> 
> [✓] Checking Python 3 installation....OK
>       Version: 3.10.6
>       Path: /nix/store/x7rgqjrlim6irhdr0rcz2kiixbqf6hlw-python3-3.10.6-env/bin/python3.10
>       Jupyter: 4.9.2
>       Kernels: julia-1.7, julia-1.8, python3
> 
> (/) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
> [✓] Checking Jupyter engine render....OK
> 
> ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
> ```
@leonvonrabenmond With the above `flake.nix`, I get no error.

quarto check all
```
sepiabrown@localhost:~/test$ quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.1.189
      Path: /nix/store/n83yi5sg4ipvcalzv4x060g9h3i0mwzr-quarto-cli-1.1.189/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.9.13
      Path: /nix/store/rdm31z7s8m6aaydnq949g2zql4wixsgd-python3-3.9.13/bin/python3
      Jupyter: 4.9.2
      Kernels: python3, ir

(|) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

[✓] Checking R installation...........OK
      Version: 4.2.0
      Path: /nix/store/didfys681km1bqi2cddyg0xjih0bn4w5-R-4.2.0/lib/R
      LibPaths:
        - /nix/store/pl9vl507lmgr2k7hc9gydnqjj8fjbh86-r-boot-1.3-28/library
        - /nix/store/1lbcqayj4q2ipgkh7bir63i7wn0l3m8g-r-class-7.3-20/library
        - /nix/store/80ywx9ms5i8c0wshcnis3f7chv17fa4w-r-MASS-7.3-57/library
        - /nix/store/gnb34lnbiz1ypa1r6ycc8c7xhn1l5k98-r-cluster-2.1.3/library
        - /nix/store/d2r0wa0rpwn5waqy7357wbasa47cl8mk-r-codetools-0.2-18/library
        - /nix/store/qv9ax81l5hm9kbr90jg5bvhpf6lafbj9-r-foreign-0.8-82/library
        - /nix/store/s0yikw2ddqxy45lq8dvg0qpggh8a0kbh-r-KernSmooth-2.23-20/library
        - /nix/store/a97sydvgy22h230c2z1h79sqmi465f5v-r-lattice-0.20-45/library
        - /nix/store/vs05vnr511zj2jl1yp9d9dsh8fa7x6ns-r-Matrix-1.4-1/library
        - /nix/store/lzksmr3ch0aap8l4niplhbqbiris9fhx-r-mgcv-1.8-40/library
        - /nix/store/vaxap6c1ahp21x81pibnixhzxhas8pdy-r-nlme-3.1-157/library
        - /nix/store/4n4z0lm050p17ka9sgmr1cq0ib96lj97-r-nnet-7.3-17/library
        - /nix/store/050ganl6fix86996nn4m4rxi4kaajlvn-r-rpart-4.1.16/library
        - /nix/store/gzb1s7zxi96a7l50fqh8mkkd3q80cf4p-r-spatial-7.3-15/library
        - /nix/store/hhgmdpcx04n8dsv84pycxdzhj28l4xad-r-survival-3.3-1/library
        - /nix/store/ncsl2jgsadd7vgyis9akgcqbisvfdd05-r-rmarkdown-2.14/library
        - /nix/store/ayjd114j2vivlqp298msxjzlglx8wqz8-r-bslib-0.3.1/library
        - /nix/store/5rpx8nl65fx4j6rjplk2c17dzm6qf47y-r-htmltools-0.5.2/library
        - /nix/store/qp5fxz7wriz0dm9chlcavba9v7sy3zl0-r-base64enc-0.1-3/library
        - /nix/store/cydjf7846jdmnx79h7g48qdb2fhvmjwh-r-digest-0.6.29/library
        - /nix/store/ahwzmr9ws4v9zz0zqknrf60nq13r6hkp-r-fastmap-1.1.0/library
        - /nix/store/y80976yrf06fjzlfjbqjis7xx9mdn2gc-r-rlang-1.0.2/library
        - /nix/store/4vgm6prk505ycx5cync885vv65d5f4la-r-jquerylib-0.1.4/library
        - /nix/store/7vwq5zzjmb561fcazvsgrfs2zr7br3ax-r-jsonlite-1.8.0/library
        - /nix/store/94wj1fsf53f21x356iv8q3x0wjg37s4i-r-sass-0.4.1/library
        - /nix/store/j5xa94q5ms8gjr362w3mn9ll03lhi520-r-fs-1.5.2/library
        - /nix/store/37bn4iyq7vwyq1j7vby7ik7i26r181rd-r-R6-2.5.1/library
        - /nix/store/y7j1hvpm5jibhdml5yy81jfcm4a47j4y-r-rappdirs-0.3.3/library
        - /nix/store/pqf2ig4k7sdm7iabbxi7bvq4hgga35s2-r-evaluate-0.15/library
        - /nix/store/2w5f03wkx5ncw4l6y5wmf5la8khzyf9d-r-knitr-1.39/library
        - /nix/store/5snyn94bqckp6gcvgmgm0wy6czaz787v-r-highr-0.9/library
        - /nix/store/fx88vq2qmq5rzdxw0i65j6zxldlnair0-r-xfun-0.31/library
        - /nix/store/kx2dinz41n7c11mxlbn4kgpjfv6pqwyi-r-stringr-1.4.0/library
        - /nix/store/nxaqplkn1x44rav2w269smivdf7p8xzw-r-glue-1.6.2/library
        - /nix/store/qa8yhxag1g9l6ggmiq3gbf90rvi4r7d1-r-magrittr-2.0.3/library
        - /nix/store/13qn0fqf1s5wzlw844miinnllw3wrv2x-r-stringi-1.7.6/library
        - /nix/store/5dbfzmyv1l5066jxh5rjrrjcac9g5g1d-r-yaml-2.3.5/library
        - /nix/store/rfb9fhdfgm5vamgjkh4fsv8r4cfdqa8j-r-tinytex-0.38/library
        - /nix/store/didfys681km1bqi2cddyg0xjih0bn4w5-R-4.2.0/lib/R/library
      rmarkdown: 2.14

[✓] Checking Knitr engine render......OK
```
quarto check jupyter
```
sepiabrown@localhost:~/test$ quarto check jupyter

[✓] Checking Python 3 installation....OK
      Version: 3.9.13
      Path: /nix/store/rdm31z7s8m6aaydnq949g2zql4wixsgd-python3-3.9.13/bin/python3
      Jupyter: 4.9.2
      Kernels: python3, ir

(\) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK
```
