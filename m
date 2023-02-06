From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Mon, 06 Feb 2023 15:26:02 +0000
Message-ID: <214924.rc1097535763@nixpkgs.nixlore.dev>
In-Reply-To: <214924.patch.bd09beae9e9c@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.patch.bd09beae9e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1097535763
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "--with-openmp"
> +    "--enable-maintainer-mode"
> +  ];
> +
> +  passthru = { inherit mpi; };
> +
> +  doCheck = true;
> +  checkPhase = ''

The results of the run are not really checked here? Right now only two things are verified: does import work and does it run without crashing. Should be maybe remove it or simplify the test?
