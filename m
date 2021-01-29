From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkgmap:_4565_=E2=86=92_4600?=
Date: Fri, 29 Jan 2021 21:04:00 +0000
Message-ID: <111182.rc567092464@nixpkgs.nixlore.dev>
In-Reply-To: <111182.rc567088320@nixpkgs.nixlore.dev>
References: <111182@nixpkgs.nixlore.dev> <111182.rc567088320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111182#discussion_r567092464
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -9,34 +9,27 @@
> [...]
> -  inherit version;
> +  version = "4600";
>  
> -  src = fetchsvn {
> -    inherit sha256;
> -    url = "https://svn.mkgmap.org.uk/mkgmap/mkgmap/trunk";
> -    rev = version;
> +  src = fetchurl {

> The main difference between **fetchurl** and **fetchzip** is in how they store the contents. fetchurl will store the unaltered contents of the URL within the Nix store. fetchzip on the other hand will decompress the archive for you, making files and directories directly accessible in the future.

@SuperSandro2000 why? what is the main reason to choose fetchzip over fetchurl in general?
