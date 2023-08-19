From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sat, 19 Aug 2023 13:55:14 +0000
Message-ID: <241537.rc1299189295@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1299189295
X-GitHub-Login: thiagokokada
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

Why do you have both `postPatch` and `pythonRelaxDeps`? I think only one or another is necessary (preferably the `pythobRelaxDeps`).
