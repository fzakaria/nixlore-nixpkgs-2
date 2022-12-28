From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.3.1
Date: Wed, 28 Dec 2022 19:37:03 +0000
Message-ID: <195395.rc1058552367@nixpkgs.nixlore.dev>
In-Reply-To: <195395.patch.f5cf6cd496a3@nixpkgs.nixlore.dev>
References: <195395@nixpkgs.nixlore.dev> <195395.patch.f5cf6cd496a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195395#discussion_r1058552367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/collision/default.nix b/pkgs/tools/security/collision/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-tzvQF4Gn0ppbst/fV4BGZuXEe7SXJBWcN6uIOXB2huc=";
> +  };
> +
> +  shardsFile = ./shards.nix;
> +
> +  crystalBinaries.collision.src = "src/collision.cr";
> +
> +  nativeBuildInputs = [ wrapGAppsHook pkg-config ];

This is GTK 4 app so it should use `wrapGAppsHook4`.
