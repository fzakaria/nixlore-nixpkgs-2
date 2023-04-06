From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 04:03:57 +0000
Message-ID: <223303.rc1159260335@nixpkgs.nixlore.dev>
In-Reply-To: <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.patch.089675b38b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1159260335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -75,13 +81,15 @@ core = stdenv.mkDerivation rec {
>  
>    inherit (common) src prePatch;
>  
> -  outputs = [ "out" "doc" ];
> +  outputs = [ "out" "doc" "crosstools" ];

I think this should probably be `dev`, or at least one of the other standard output names.  There seems to be some consensus that we should use the standard ones except when none of them are even remotely applicable.

I don't know the entire reasoning for this, but @SuperSandro2000 probably does; he is the one who pointed this out to me.
