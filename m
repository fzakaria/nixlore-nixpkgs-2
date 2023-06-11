From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 15:13:22 +0000
Message-ID: <237199.rc1225842742@nixpkgs.nixlore.dev>
In-Reply-To: <237199.rc1225841545@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev> <237199.rc1225841545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#discussion_r1225842742
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -64,11 +64,9 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # Use shared libraries to decrease size
> -  buildFlags = [ "shared" ];
> -
>    makeFlags = [
>      "prefix=$(out)"
> +    "shared=yes"

I'm not strictly opposed to making this change, but in practice there are other issues that would need to be addressed as well (the `.pc` file is wrong/broken for static libs since it doesn't include transitive dependencies), and I figure using `isStatic` might give the impression that this is a supported configuration when it's clearly not.

I'm not planning to address the further issues with static builds in this PR, I just happened to find this while helping someone on #dev:nixos.org earlier today.
