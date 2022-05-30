From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Mon, 30 May 2022 09:46:44 +0000
Message-ID: <175297.c1140942682@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1140942682
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is not so tiny after all then!

I tried using `fetchSubmodules` locally, but it did not work as expected. So I must be doing something wrong. Since I am not very deep into writing nix derivations, I decided to file this bug report. Maybe we can work on finding a setup that works and document a workaround here?

The alternative would be two create to separate derivations in nixpkgs, like `pico-sdk` and `pico-sdk-tinyusb` or something like this. Or to simply use the sdk entirely outside of nix. Which is sad because it means the setup will be far less reproducible.

My local setup right now is a `flake.nix` looking like this which I run with `nix develop`: 

```nix
{
  description = "Basic rpi pico development shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/master";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: 
    let
      pico-sdk131 = with pkgs; (pico-sdk.overrideAttrs (o:
        rec {
        pname = "pico-sdk";
        version = "1.3.1";
        src = fetchFromGitHub {
          fetchSubmodules = true;
          owner = "raspberrypi";
          repo = pname;
          rev = version;
          sha256 = "sha256-Yf3cVFdI8vR/qcxghcx8fsbYs1qD8r6O5aqZ0AkSLDc=";
        };
        }));
      pkgs = nixpkgs.legacyPackages.${system};
    in {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            cmake
            gcc-arm-embedded
            libusb1
            openocd
            pico-sdk131
            picotool
            ];
          shellHook = with pkgs; ''
            export PICO_SDK_PATH="${pico-sdk131}/lib/pico-sdk"
            '';
          };
        });
}
```

So as you can see I override a number of the attributes of your derivation to get the latest version of the sdk. And I try to fetch the submodules. But I am not sure why it isn't working. Because cmake is unimpressed so far. When I give it a local `$PICO_SDK_PATH` and use the `'git submodule update --init` command inside the repo, it works flawlessly. 

Using the sdk in the nix store, cmake still tells me 
```
[cmake] CMake Warning at /nix/store/9zwkkbkgjvpdmsfjddm64qfsdmjxf8nw-pico-sdk-1.3.1/lib/pico-sdk/src/rp2_common/tinyusb/CMakeLists.txt:10 (message):
[cmake]   TinyUSB submodule has not been initialized; USB support will be unavailable
[cmake]   hint: try 'git submodule update --init' from your SDK directory
[cmake]   (/nix/store/9zwkkbkgjvpdmsfjddm64qfsdmjxf8nw-pico-sdk-1.3.1/lib/pico-sdk).
```
