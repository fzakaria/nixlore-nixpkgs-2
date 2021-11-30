From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: add aarch64-linux compile flags
Date: Tue, 30 Nov 2021 23:24:03 +0000
Message-ID: <148069.rc759737687@nixpkgs.nixlore.dev>
In-Reply-To: <148069.patch.ed5709050c69@nixpkgs.nixlore.dev>
References: <148069@nixpkgs.nixlore.dev> <148069.patch.ed5709050c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148069#discussion_r759737687
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -59,6 +59,7 @@ buildPythonPackage rec {
>      ${stdenv.cc}/bin/c++ linux_and_mac/attach.cpp -Ilinux_and_mac -fPIC -nostartfiles ${{
>        "x86_64-linux"   = "-shared -m64 -o attach_linux_amd64.so";
>        "i686-linux"     = "-shared -m32 -o attach_linux_x86.so";
> +      "aarch64-linux"  = "-shared -o attach_linux_arm64.so";

I based these arguments off of `linux_and_mac/compile_linux.sh` & `linux_and_mac/compile_mac.sh`, but I suppose we don't actually need to specify the architecture with the way stdenv is setup :sweat_smile:
