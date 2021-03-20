From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 23:14:08 +0000
Message-ID: <116953.rc598176077@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598155663@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598155663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598176077
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -1,14 +1,38 @@
> [...]
> +    ])
> +    else with ocaml-ng.ocamlPackages_4_05; [
> +      ocaml
> +      camlp4
> +    ];
> +
> +  # extraPatch gets appended to the default prePatch. If prePatch is given,
> +  # it overrides the default prePatch and extraPatch is irrelevant

Yeah, more testing would be great! I also suspect haxe 4.x needs one or two extra seds like the 3.x versions.

idk, there is only one special case so its worth it I'd say, especially if we'll remove 3.2 at some point.
