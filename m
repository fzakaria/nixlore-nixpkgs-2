From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Thu, 25 Mar 2021 18:14:11 +0000
Message-ID: <116953.rc601733708@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc598155663@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc598155663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r601733708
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

Since we only really needed `extraPatch` in 3.4, doesn't seem that worth it actually. Removed in favor of a simpler model.
