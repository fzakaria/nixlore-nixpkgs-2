From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: init at 0.21.1
Date: Sun, 21 Apr 2024 16:58:00 +0000
Message-ID: <220785.rc1573855211@nixpkgs.nixlore.dev>
In-Reply-To: <220785.patch.d3f25d54bbe9@nixpkgs.nixlore.dev>
References: <220785@nixpkgs.nixlore.dev> <220785.patch.d3f25d54bbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220785#discussion_r1573855211
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-qSzEpxktdAV+mHa+586mKvpclCpXR6sE7HNcPZywd4s=";
> +
> +  # Increase minimum go version to 1.17 as the build fails with 1.16
> +  # due to modules requiring code that was introduced in 1.17
> +  # PR submitted upstream: https://github.com/svix/svix-cli/pull/103
> +  patches = [ ./increase-minimum-go.patch ];

please `fetchpatch` the PR rather than vendor the patch
