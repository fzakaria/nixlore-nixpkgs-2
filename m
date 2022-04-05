From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Tue, 05 Apr 2022 12:09:39 +0000
Message-ID: <164132.rc842709053@nixpkgs.nixlore.dev>
In-Reply-To: <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev> <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#discussion_r842709053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipfetch/default.nix b/pkgs/tools/networking/ipfetch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "fc295bfda4f9fea6eee9f6f3f2dabc26b6f25be4";
> +    sha256 = "sha256-YKQ9pRBj2hgPg2ShCqWGxzHs/n7kNhKRNyElRDwHDBU=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ bash wget ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  patchPhase = ''

Please don't overwrite patchPhase, use postPatch instead.
