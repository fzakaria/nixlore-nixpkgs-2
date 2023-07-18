From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: Reduce closure size
Date: Tue, 18 Jul 2023 12:35:26 +0000
Message-ID: <241476.rc1266705383@nixpkgs.nixlore.dev>
In-Reply-To: <241476.rc1262706680@nixpkgs.nixlore.dev>
References: <241476@nixpkgs.nixlore.dev> <241476.rc1262706680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241476#discussion_r1266705383
X-GitHub-Login: Julow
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

I changed to this form because I want the enable flag, the package and the corresponding boolean value to be tied together. I would like to avoid checking for `jsooSupport` in two places.

I feel the need for this because in my first attempt, I got this wrong and forgot the enable flag.
Note that the enabled flags are all generated, `false` is passed to disabled deps.
