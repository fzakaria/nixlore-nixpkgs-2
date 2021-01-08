From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Fri, 08 Jan 2021 14:58:42 +0000
Message-ID: <105877.rc553992448@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc553783402@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc553783402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r553992448
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -5,57 +5,77 @@
> [...]
> +  versionAtLeast = v: (version == "dev") || (stdenv.lib.versionAtLeast coq-version v);
> +  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
>      "-lablgtkdir ${ocamlPackages.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt";
>    csdpPatch = if csdp != null then ''
>      substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
>      substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
>    '' else "";
> +  ocamlPackages = if !isNull (args.customOcamlPackages or null)

No, since it is `args.customOcamlPackages` it is not set if it is not passed, only `customOcamlPackages` is always set.
Now I use `customOcamlPackages` instead of directly `ocamlPackages` I can simplify this code anyway and remove both `args` and `or null`, thanks for attracting my attention to this piece of code.
