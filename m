From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: fix segfault caused by libusb incompatibility
Date: Fri, 08 Apr 2022 10:41:17 +0000
Message-ID: <167844.rc845983487@nixpkgs.nixlore.dev>
In-Reply-To: <167844.patch.aa3fd4aed55f@nixpkgs.nixlore.dev>
References: <167844@nixpkgs.nixlore.dev> <167844.patch.aa3fd4aed55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167844#discussion_r845983487
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd/default.nix b/pkgs/development/embedded/openocd/default.nix
> @@ -21,6 +22,14 @@ stdenv.mkDerivation rec {
>    buildInputs = [ hidapi libftdi1 libusb1 ]
>      ++ lib.optional stdenv.isLinux libgpiod;
>  
> +  patches = [
> +    (fetchpatch

Can you add a comment here explaining why this patch is necessary and saying when it can or should be removed?

Having it in the commit message is good, but having it right in the code can also be quite helpful.
