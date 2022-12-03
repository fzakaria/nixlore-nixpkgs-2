From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olaris-server: init at 0.4.0
Date: Sat, 03 Dec 2022 01:49:09 +0000
Message-ID: <203710.rc1038661543@nixpkgs.nixlore.dev>
In-Reply-To: <203710.rc1038654680@nixpkgs.nixlore.dev>
References: <203710@nixpkgs.nixlore.dev> <203710.rc1038654680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203710#discussion_r1038661543
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/olaris/default.nix b/pkgs/servers/olaris/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    olaris-react = fetchzip {
> +      url = "https://gitlab.com/api/v4/projects/olaris%2Folaris-react/jobs/artifacts/v${version}/download?job=build";
> +      extension = "zip";
> +      hash = "sha256-MkxBf/mGvtiOu0e79bMpd9Z/D0eOxhzPE+bKic//viM=";
> +    };
> +  in ''
> +    # cannot build olaris-react https://github.com/NixOS/nixpkgs/issues/203708
> +    cp -r ${olaris-react} react/build

correct, `go:embed` does not traverse symlinks: golang/go#44507
