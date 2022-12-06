From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdds: Get source archives from gitlab
Date: Tue, 06 Dec 2022 04:39:00 +0000
Message-ID: <204729.rc1040454182@nixpkgs.nixlore.dev>
In-Reply-To: <204729.rc1040421966@nixpkgs.nixlore.dev>
References: <204729@nixpkgs.nixlore.dev> <204729.rc1040421966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204729#discussion_r1040454182
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mdds/default.nix b/pkgs/development/libraries/mdds/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "2.0.2";
>  
>    src = fetchurl {
> -    url = "https://kohei.us/files/${pname}/src/${pname}-${version}.tar.bz2";
> +    url = "https://gitlab.com/${pname}/${pname}/-/archive/${version}/mdds-${version}.tar.bz2";

They're not. The tarball from `fetchFromGitLab` lacks all the generated autotooling and requires `nativeBuildInputs = [ autoreconfHook ];`. I think we should stick with upstream's release archives unless we have some pressing reason to go to the repo at a specific ref.
