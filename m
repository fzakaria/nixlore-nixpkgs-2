From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.40 -> 5.41
Date: Thu, 21 Oct 2021 09:39:03 +0000
Message-ID: <142447.rc733501080@nixpkgs.nixlore.dev>
In-Reply-To: <142447.patch.956e2c24755d@nixpkgs.nixlore.dev>
References: <142447@nixpkgs.nixlore.dev> <142447.patch.956e2c24755d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142447#discussion_r733501080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -2,28 +2,20 @@
> [...]
>  
>    nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) file;
>    buildInputs = [ zlib ]
>      ++ lib.optional stdenv.hostPlatform.isWindows libgnurx;
>  
> -  patches = [
> -    # Fix the mime type detection of xz file. Is merged in master.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
