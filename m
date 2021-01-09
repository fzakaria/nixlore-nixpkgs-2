From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Sat, 09 Jan 2021 10:39:10 +0000
Message-ID: <105877.rc554362876@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc553443150@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc553443150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r554362876
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -5,57 +5,76 @@
> [...]
> +  versionAtLeast = v: (version == "dev") || (stdenv.lib.versionAtLeast coq-version v);
> +  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
>      "-lablgtkdir ${ocamlPackages.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt";
>    csdpPatch = if csdp != null then ''
>      substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
>      substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
>    '' else "";
> +  ocamlPackages = if isNull (args.ocamlPackages or null) then args.ocamlPackages else

What I meant about this overriding scheme being ad-hoc, is that there is an argument whose only purpose is overriding. Notice that now there are two ways to override the ocamlPackages set: either by setting `customOCamlPackages` or by overriding, say, `ocamlPackages_4_10`.
