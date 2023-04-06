From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 05:01:21 +0000
Message-ID: <223303.rc1159284019@nixpkgs.nixlore.dev>
In-Reply-To: <223303.rc1159260335@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.rc1159260335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1159284019
X-GitHub-Login: apfelkuchen6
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

`dev` sounds reasonable enough to me, even though the output is only useful for cross-building texlive.bin (it generates one of the source files)
