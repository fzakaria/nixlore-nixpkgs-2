From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding single option to mathcomp-analysis
Date: Sun, 02 Oct 2022 15:28:19 +0000
Message-ID: <193162.rc985255798@nixpkgs.nixlore.dev>
In-Reply-To: <193162.patch.9e2eba285c87@nixpkgs.nixlore.dev>
References: <193162@nixpkgs.nixlore.dev> <193162.patch.9e2eba285c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193162#discussion_r985255798
X-GitHub-Login: CohenCyril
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

```suggestion
          intra-deps
          ++ optionals (elem package [ "classical" "single" ]) classical-deps
          ++ optionals (elem package [ "analysis" "single" ]) analysis-deps
```
