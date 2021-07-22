From: "PulellaP" <PulellaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change link and hash for linux64
Date: Thu, 22 Jul 2021 15:49:11 +0000
Message-ID: <130996.rc674936807@nixpkgs.nixlore.dev>
In-Reply-To: <130996.rc674412580@nixpkgs.nixlore.dev>
References: <130996@nixpkgs.nixlore.dev> <130996.rc674412580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130996#discussion_r674936807
X-GitHub-Login: PulellaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -94,8 +94,8 @@ let
>  
>    srcs = {
>      x86_64-linux = fetchurl {
> -      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
> -      sha256 = "16zk7d0sxm2j00vb002mjj38wxcxxlahnfdb9lmkmkfms9p9xfkb";
> +      url = "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";

This is what I get when I try to install it. Its the same thing when I replace "tor-browser-bundle-bin" with "torbrowser"

!!Note where it says "curl: (22) The requested URL returned error: 404"

nix-shell -p tor-browser-bundle-bin
these derivations will be built:
  /nix/store/vikjzv2kbjh8kd9z413zwqpx3qipcjn5-tor-browser-linux64-10.0.18_en-US.tar.xz.drv
  /nix/store/pfsvdpya436169hm4fpzj7dymwpgq9nk-tor-browser-bundle-bin-10.0.18.drv
building '/nix/store/vikjzv2kbjh8kd9z413zwqpx3qipcjn5-tor-browser-linux64-10.0.18_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/10.0.18/tor-browser-linux64-10.0.18_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   266    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-10.0.18_en-US.tar.xz from any mirror
builder for '/nix/store/vikjzv2kbjh8kd9z413zwqpx3qipcjn5-tor-browser-linux64-10.0.18_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/pfsvdpya436169hm4fpzj7dymwpgq9nk-tor-browser-bundle-bin-10.0.18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pfsvdpya436169hm4fpzj7dymwpgq9nk-tor-browser-bundle-bin-10.0.18.drv' failed


But when I use this

nix-shell -p torbrowser -I nixpkgs=https://github.com/PulellaP/nixpkgs/archive/patch-1.tar.gz

It builds and I can run the tor-browser command in the shell and the torbrowser opens up.
