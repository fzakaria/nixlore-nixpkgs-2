From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun-baseline: init at 0.7.0
Date: Fri, 21 Jul 2023 23:48:54 +0000
Message-ID: <203379.rc1271171200@nixpkgs.nixlore.dev>
In-Reply-To: <203379.patch.3975fb8a5d80@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev> <203379.patch.3975fb8a5d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379#discussion_r1271171200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun-baseline/default.nix b/pkgs/development/web/bun-baseline/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-${dist.shortName}-${dist.arch}-baseline.zip";
> +    sha256 = dist.sha256;
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenvNoCC.isLinux [ autoPatchelfHook ];

we want to build from source
