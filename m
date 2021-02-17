From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.uucp: 11.0.0 -> 13.0.0
Date: Wed, 17 Feb 2021 17:00:07 +0000
Message-ID: <113311.rc577782592@nixpkgs.nixlore.dev>
In-Reply-To: <113311.rc577384365@nixpkgs.nixlore.dev>
References: <113311@nixpkgs.nixlore.dev> <113311.rc577384365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113311#discussion_r577782592
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
> @@ -1,30 +1,45 @@
> [...]
>    webpage = "https://erratique.ch/software/${pname}";
> +  minimumOCamlVersion = "4.03";
> +  doCheck = true;
>  in
>  
> -assert lib.versionAtLeast ocaml.version "4.01";
> +assert lib.assertMsg (lib.versionAtLeast ocaml.version minimumOCamlVersion)
> +  "${pname} needs at least OCaml ${minimumOCamlVersion}";

Wait, I'm stupid, I was on the wrong branch. Probably not good UX. I wonder why trace and throw messages are treated differently by `nix-env`, but I'll make another PR reverting this change anyways.
