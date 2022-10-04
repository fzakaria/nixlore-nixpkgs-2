From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding single option to mathcomp-analysis
Date: Tue, 04 Oct 2022 15:49:30 +0000
Message-ID: <193162.rc987061606@nixpkgs.nixlore.dev>
In-Reply-To: <193162.rc985255798@nixpkgs.nixlore.dev>
References: <193162@nixpkgs.nixlore.dev> <193162.rc985255798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193162#discussion_r987061606
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -36,20 +37,24 @@ let
> [...]
> -             [ mathcomp.ssreflect mathcomp.algebra mathcomp-finmap ]
> -           else
> -             [ mathcomp.field mathcomp-bigenough mathcomp-real-closed ])
> -          ++ [ analysis-deps ];
> +          if package == "single" then classical-deps ++ analysis-deps else
> +            (if package == "classical" then classical-deps
> +             else analysis-deps)
> +            ++ [ intra-deps ];

@CohenCyril thanks, done, CI green again: https://github.com/coq-community/coq-nix-toolbox/pull/122
