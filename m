From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: 0.3.1 -> 0.3.6
Date: Fri, 12 Mar 2021 08:27:24 +0000
Message-ID: <115992.rc592990652@nixpkgs.nixlore.dev>
In-Reply-To: <115992.rc592973981@nixpkgs.nixlore.dev>
References: <115992@nixpkgs.nixlore.dev> <115992.rc592973981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115992#discussion_r592990652
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -25,4 +32,12 @@ with lib; mkCoqDerivation {
>      maintainers = [ maintainers.cohencyril ];
>      license = licenses.cecill-c;
>    };
> -}
> +}; in
> +mca.overrideAttrs (o:
> +  let ext = { propagatedBuildInputs = o.propagatedBuildInputs
> +                                      ++ [ hierarchy-builder ]; };

What’s wrong with writing `propagatedBuildInputs = [ mathcomp.ssreflect … mathcomp-real-closed ] ++ optional (version == "dev" || versions.isGe "0.3.4" version) hierarchy-builder`?
