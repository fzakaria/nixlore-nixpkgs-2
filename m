From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvorbis: Remove flags not recognized by clang
Date: Fri, 14 Oct 2022 17:26:31 +0000
Message-ID: <195968.rc995980203@nixpkgs.nixlore.dev>
In-Reply-To: <195968.patch.84f8cd27ad0c@nixpkgs.nixlore.dev>
References: <195968@nixpkgs.nixlore.dev> <195968.patch.84f8cd27ad0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195968#discussion_r995980203
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
> @@ -16,6 +17,10 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  preConfigure = lib.optionalString (stdenv.cc.isClang or false) ''
> +    sed s/\-mno\-ieee\-fp// -i {configure,configure.ac}
> +  '';

Add a comment explaining why this is needed.
