From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix static build
Date: Thu, 12 Nov 2020 04:10:24 +0000
Message-ID: <103270.c725817705@nixpkgs.nixlore.dev>
In-Reply-To: <103270@nixpkgs.nixlore.dev>
References: <103270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103270#issuecomment-725817705
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works for me:
> 
> ```diff
> diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
> index 46c29e2fa12..4362aec7da6 100644
> --- a/pkgs/development/libraries/audiofile/default.nix
> +++ b/pkgs/development/libraries/audiofile/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
>    # fix build with gcc9
>    NIX_CFLAGS_LINK = lib.optional (stdenv.system == "i686-linux") "-lgcc";
>  
> +  LIBTOOL_FLAGS = lib.optionalString stdenv.targetPlatform.isStatic "-static";
> +
>    patches = [
>      ./gcc-6.patch
>      ./CVE-2015-7747.patch
> ```

Weird, doesn't work for me, I still have to keep both my hacks in
