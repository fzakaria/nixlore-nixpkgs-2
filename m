From: "M3chanism" <M3chanism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris Battle.net Install fails due to `curl`.
Date: Sun, 05 Mar 2023 04:30:31 +0000
Message-ID: <214375.c1454987126@nixpkgs.nixlore.dev>
In-Reply-To: <214375@nixpkgs.nixlore.dev>
References: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375#issuecomment-1454987126
X-GitHub-Login: M3chanism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: SORRY! It's working now. Just had to delete ~/.local/share/lutris after adding pkgs.libnghttp2. Thanks a bunch @rhogenson !

> I was definitely over-complicating it before. All that's needed is to add libnghttp2 into the FHS. So lutris.override works just fine:
> 
> ```
> lutris.override {
>   extraPkgs = pkgs: [ pkgs.libnghttp2 ];
> }
> ```
> 
> I'll work on a pull request.

Hey man, not sure if I'm doing something wrong, but I'm still getting the same error. added the following to my configuration.nix under systemPackages:


```
    lutris (
      lutris.override {
        extraPkgs = pkgs: [ pkgs.libnghttp2 ];
      }
    )
```
Ran nixos-rebuild switch and rebooted for good measure. Am I doing something wrong here?

Here's the error:
```
lutris-wrapper: /home/justinr/.local/share/lutris/runtime/winetricks/winetricks
Started initial process 2410 from /home/justinr/.local/share/lutris/runtime/winetricks/winetricks --unattended --force arial vcrun2019 win10
Start monitoring process.
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Github down? version '' doesn't appear to be a valid version
------------------------------------------------------
Executing mkdir -p /home/justinr/lutris
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20220411-next - sha256sum: 50b745d7f46ead56fd0c9e6d753d53ea0ae368c988434c25d65fec66307e5d4f with wine-5.12-14597-gebddb11d699 (Staging) and WINEARCH=win64
Executing w_do_call arial
Executing mkdir -p /home/justinr/lutris
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Executing load_arial 
Executing cd /home/justinr/.cache/winetricks/corefonts
Downloading https://mirrors.kernel.org/gentoo/distfiles/arial32.exe to /home/justinr/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
Executing cd /home/justinr/.cache/winetricks/corefonts
Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arial32.exe to /home/justinr/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arial32.exe failed
------------------------------------------------------
Monitored process exited.
Initial process has exited (return code: 256)
Exit with return code 256
```
