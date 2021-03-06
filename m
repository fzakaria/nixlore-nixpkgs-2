From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Sat, 06 Mar 2021 18:42:52 +0000
Message-ID: <95863.rc588915991@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r588915991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14603,6 +14603,12 @@ in
>  
>    pybind11 = pythonPackages.pybind11;
>  
> +  pylode = callPackage ../misc/pylode {
> +    inherit (python3Packages)
> +      buildPythonApplication dateutil falcon gunicorn isodate jinja2 markdown
> +      rdflib rdflib-jsonld requests six beautifulsoup4;

Could you please put all of those details inside `pylode/default.nix`? It's just not common to do this and it's not necessary - you can import `python3Packages` inside `pylode/default.nix`.
