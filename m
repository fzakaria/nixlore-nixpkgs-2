From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Thu, 24 Aug 2023 13:05:02 +0000
Message-ID: <241537.rc1304291761@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1299189295@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1299189295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1304291761
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +    };
> +
> +    pythonRelaxDeps = [
> +      "scikit-learn"
> +      "pyqtgraph" # TODO: remove after bump with a version greater than 0.13.1
> +    ];
> +
> +    postPatch = ''

`pythonRelaxDepsHook` for some reason is not kicking in so I added that patch phase.

postBuild launches without problems tho but no mentions of `pythonRelaxDepsHook` in the logs
