From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: Reduce closure size
Date: Thu, 13 Jul 2023 15:10:29 +0000
Message-ID: <241476.rc1262706680@nixpkgs.nixlore.dev>
In-Reply-To: <241476.patch.61be11bbc286@nixpkgs.nixlore.dev>
References: <241476@nixpkgs.nixlore.dev> <241476.patch.61be11bbc286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241476#discussion_r1262706680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -3,10 +3,23 @@
> [...]
> +    { pkg = lwt; enable_flag = "--with-lwt"; enabled = lwtSupport; }
> +    { pkg = cmdliner; enable_flag = "--with-cmdliner"; enabled = cmdlinerSupport; }
> +  ];
> +  enable_flags =
> +    map (d: "${d.enable_flag} ${lib.boolToString d.enabled}") optional_deps;
> +  optional_buildInputs =
> +    map (d: d.pkg) (lib.filter (d: d.enabled) optional_deps);
>  in

To simplify this we can just use lib.optionals and lib.optionalString below
