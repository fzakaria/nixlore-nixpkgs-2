From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.22.08 -> 6.24.00
Date: Sun, 16 Jan 2022 20:36:37 +0000
Message-ID: <125802.rc785491445@nixpkgs.nixlore.dev>
In-Reply-To: <125802.rc785443812@nixpkgs.nixlore.dev>
References: <125802@nixpkgs.nixlore.dev> <125802.rc785443812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125802#discussion_r785491445
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -28,18 +28,27 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs build/unix/
>    '' + lib.optionalString noSplash ''
>      substituteInPlace rootx/src/rootx.cxx --replace "gNoLogo = false" "gNoLogo = true"
>    '';
>  
>    cmakeFlags = [
>      "-Drpath=ON"
> +    "-DCMAKE_CXX_STANDARD=17"

I don't remember, and I think this is probably NOT needed. Sorry. 

The most likely scenario is: I enabled C++ 17 in my local ROOT version, and that worked fine so I didn't change that flag back in the pull request, which is based on my local ROOT.
