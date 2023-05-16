From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: build offline documentation in separate derivation
Date: Tue, 16 May 2023 20:30:54 +0000
Message-ID: <229569.rc1195664107@nixpkgs.nixlore.dev>
In-Reply-To: <229569.rc1194003031@nixpkgs.nixlore.dev>
References: <229569@nixpkgs.nixlore.dev> <229569.rc1194003031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229569#discussion_r1195664107
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -54,16 +58,34 @@ buildPythonPackage rec {
> [...]
> +      ];
> +
> +      inherit (python) pythonVersion;
> +      inherit meta;
> +    };
>    };
> +
> +  inherit meta;

Good point. Got rid of let-in, moved everything into `passthru.doc`. Patch became smaller. No rebuilds since previous revision.
