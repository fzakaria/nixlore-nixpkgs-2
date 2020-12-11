From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: init at 0.5.0
Date: Fri, 11 Dec 2020 20:17:17 +0000
Message-ID: <106483.rc541242366@nixpkgs.nixlore.dev>
In-Reply-To: <106483.rc541240919@nixpkgs.nixlore.dev>
References: <106483@nixpkgs.nixlore.dev> <106483.rc541240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106483#discussion_r541242366
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false;
> +
> +  subPackages = [ "cmd/flux" ];
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.VERSION=${version}" ];

at least the `-ldflags=-s -w` bit, the version bit makes sense
