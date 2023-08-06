From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noseyparker: init at 0.11.0
Date: Sun, 06 Aug 2023 12:00:22 +0000
Message-ID: <209415.rc1285208273@nixpkgs.nixlore.dev>
In-Reply-To: <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
References: <209415@nixpkgs.nixlore.dev> <209415.patch.2d84baa90cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209415#discussion_r1285208273
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "noseyparker";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "praetorian-inc";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-7hDrHYxVKduQl3kpLUHEXDPKTz1B74GjxKC5XEPYEmc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
