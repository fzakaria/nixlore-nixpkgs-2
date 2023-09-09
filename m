From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 09 Sep 2023 06:07:55 +0000
Message-ID: <247157.rc1320493087@nixpkgs.nixlore.dev>
In-Reply-To: <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1320493087
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "nwg-look";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "nwg-piotr";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-wUI58qYkVYgES87HQ4octciDlOJ10oJldbUkFgxRUd4=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
