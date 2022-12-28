From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.3.1
Date: Wed, 28 Dec 2022 19:40:54 +0000
Message-ID: <195395.rc1058553792@nixpkgs.nixlore.dev>
In-Reply-To: <195395.patch.f5cf6cd496a3@nixpkgs.nixlore.dev>
References: <195395@nixpkgs.nixlore.dev> <195395.patch.f5cf6cd496a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195395#discussion_r1058553792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/collision/default.nix b/pkgs/tools/security/collision/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  shardsFile = ./shards.nix;
> +
> +  crystalBinaries.collision.src = "src/collision.cr";
> +
> +  nativeBuildInputs = [ wrapGAppsHook pkg-config ];
> +
> +  buildInputs = [ libadwaita openssl ];

It is preferable to list direct dependencies like `gtk4` explicitly. That way it will work even when other dependencies stop propagating them.
