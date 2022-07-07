From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Thu, 07 Jul 2022 00:41:36 +0000
Message-ID: <180252.rc915355155@nixpkgs.nixlore.dev>
In-Reply-To: <180252.rc914358626@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.rc914358626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r915355155
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -19,33 +33,49 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    doCheck = false;
>  
>    pythonImportsCheck = [ "trackma" ];
>  
> -  # FIXME(trackma-qt): https://github.com/NixOS/nixpkgs/pull/179715#issuecomment-1171371059
>    postDist = ''
> -    rm $out/bin/trackma-qt
> +    ${lib.optionalString (!withQt) "rm $out/bin/trackma-qt"}

Perfectly normal for beginners. After some months and years practicing it will become natural.
