From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcat: init at 1.1.0
Date: Fri, 28 Jul 2023 15:03:27 +0000
Message-ID: <245870.rc1277673690@nixpkgs.nixlore.dev>
In-Reply-To: <245870.patch.3fe70ce0024a@nixpkgs.nixlore.dev>
References: <245870@nixpkgs.nixlore.dev> <245870.patch.3fe70ce0024a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245870#discussion_r1277673690
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgcat/default.nix b/pkgs/servers/sql/pgcat/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "pgcat";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "postgresml";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-ESHBOh9JSzu6Zxh0z/+nebumi/zyFVdTK0DIwR/46Xo=";

This is optional since it could be automatized treewide at some point.

The idea is to avoid using `sha256` as attribute and use `hash` everywhere.

Since there could be different hashing algorithms in use, this make sense.
