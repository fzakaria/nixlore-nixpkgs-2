From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Mon, 24 May 2021 01:58:52 +0000
Message-ID: <124175.rc637642610@nixpkgs.nixlore.dev>
In-Reply-To: <124175.patch.ea55d23cd86e@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev> <124175.patch.ea55d23cd86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#discussion_r637642610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -35,6 +35,8 @@ python3Packages.buildPythonApplication rec {
>  
>      # When generating manpage, use the installed version
>      substituteInPlace doc/Makefile --replace "../bin" "$out/bin"
> +
> +    sed -e 's/  Stream/Stream/g' -i tests/data/mp3_expected_diff

Please use substituteInPlace because sed will silently fail.
