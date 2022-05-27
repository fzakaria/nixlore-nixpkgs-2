From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-black,openmoji-color: fix hanging builds
Date: Fri, 27 May 2022 16:31:30 +0000
Message-ID: <174795.rc883769805@nixpkgs.nixlore.dev>
In-Reply-To: <174795.patch.6ee6794c8ca4@nixpkgs.nixlore.dev>
References: <174795@nixpkgs.nixlore.dev> <174795.patch.6ee6794c8ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174795#discussion_r883769805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -14,6 +17,34 @@ let
> [...]
> +        sha256 = "06yyf90605aq6ppfiz83mqkdmnaq5418axp9jgsjyjq78b00xb29";
> +      })
> +    ];
> +    buildInputs = old.buildInputs ++ [ libuninameslist ];
> +  });
> +  scfbuild-with-fontforge-20201107 = scfbuild.override (old: {
> +    fontforge = fontforge-20201107;
> +  });

```suggestion
  scfbuild = scfbuild.override (old: {
    inherit fontforge;
  });
```
