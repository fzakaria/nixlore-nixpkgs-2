From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: post python-unstable/staging-next merge fixes
Date: Thu, 07 Apr 2022 18:13:11 +0000
Message-ID: <167679.rc845437991@nixpkgs.nixlore.dev>
In-Reply-To: <167679.rc845391262@nixpkgs.nixlore.dev>
References: <167679@nixpkgs.nixlore.dev> <167679.rc845391262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167679#discussion_r845437991
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/networkx/default.nix b/pkgs/development/python-modules/networkx/default.nix
> @@ -23,6 +24,10 @@ buildPythonPackage rec {
>      pytest
>    '';
>  
> +  passthru.tests = {
> +    inherit sage;

Upstream Sage is undergoing a modularization effort, so it is possible that next year we'll be able to add just Sage tests involving graphs here. In the meantime, though, I think Sage should only be added to "important" dependencies'  `passthru.tests` (e.g., Singular, GAP, Maxima, PARI, perhaps SymPy).
