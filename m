From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Fri, 08 Jul 2022 15:45:03 +0000
Message-ID: <175297.c1179132566@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1179132566
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@icodeforyou-dot-net make sure to remove files in your build directory.

I managed to get things to work. This is my `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:
  let
    pico-sdk140 = with pkgs; pico-sdk.overrideAttrs(oldAttrs:
        rec {
        pname = "pico-sdk";
        version = "1.4.0";
        src = fetchFromGitHub {
          fetchSubmodules = true;
          owner = "raspberrypi";
          repo = pname;
          rev = version;
          sha256 = "sha256:1wihm752wm3mnnrqnr7vjvrlzrhpd418jgf9i5bfajri45qrl6vs";
        };
        });
  in
  pkgs.mkShell {
    nativeBuildInputs = with pkgs; [ pico-sdk140 cmake gcc-arm-embedded git ];

    shellHook = ''
    export PICO_SDK_PATH=${pico-sdk140.out}/lib/pico-sdk/
    '';
}
```
Then I have:
```bash
nix-shell
git clone https://github.com/raspberrypi/pico-examples
cd pico-examples
mkdir build
cd build
cmake -DPICO_BOARD=pico_w -DWIFI_SSID="Your Network" -DWIFI_PASSWORD="Your Password" ..
```
An I get:
```
Using PICO_SDK_PATH from environment ('/nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/')
PICO_SDK_PATH is /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk
Defaulting PICO_PLATFORM to rp2040 since not specified.
Defaulting PICO platform compiler to pico_arm_gcc since not specified.
-- Defaulting build type to 'Release' since not specified.
PICO compiler is pico_arm_gcc
-- The C compiler identification is GNU 10.3.1
-- The CXX compiler identification is GNU 10.3.1
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/2xk4mcxwh6c3xbk68x07w0pjndy6c0wx-gcc-arm-embedded-10.3.1/bin/arm-none-eabi-gcc
Build type is Release
PICO target board is pico_w.
Using CMake board configuration from /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/src/boards/pico_w.cmake
Using board configuration from /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/src/boards/include/boards/pico_w.h
-- Found Python3: /home/brodul/.nix-profile/bin/python3.11 (found version "3.11.0") found components: Interpreter 
TinyUSB available at /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/lib/tinyusb/src/portable/raspberrypi/rp2040; enabling build support for USB.
cyw43-driver available at /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/lib/cyw43-driver
lwIP available at /nix/store/ws1s6in360l1wkm1237ii2hwz7xqs9ym-pico-sdk-1.4.0/lib/pico-sdk/lib/lwip
Enabling build support for Pico W wireless.
Skipping tcp_client example as TEST_TCP_SERVER_IP is not defined
Skipping Pico W FreeRTOS examples as FREERTOS_KERNEL_PATH not defined
-- Configuring done
-- Generating done
-- Build files have been written to: /tmp/banana/pico-examples/build
```
Lost a bunch of time because CMake is caching a lot of stuff in the `build` folder.
