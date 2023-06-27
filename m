From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.succulent: init at 0.2.3
Date: Tue, 27 Jun 2023 19:08:13 +0000
Message-ID: <240097.rc1244224870@nixpkgs.nixlore.dev>
In-Reply-To: <240097.patch.1222f87acb4c@nixpkgs.nixlore.dev>
References: <240097@nixpkgs.nixlore.dev> <240097.patch.1222f87acb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240097#discussion_r1244224870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  # create flask and pandas versions consistent
> +  preBuild = ''
> +    toml-adapt -path pyproject.toml -a change -dep flask -ver X
> +    toml-adapt -path pyproject.toml -a change -dep pandas -ver X
> +  '';

IMHO, we should stick to `pythonRelaxDepsHook` when dealing with issues related to dependencies. `toml-adapt` seems to be able to do the job but my guess is that most of the reviewers are not familiar with it.
