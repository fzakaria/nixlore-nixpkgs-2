From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init livekit and livekit-cli
Date: Sun, 06 Aug 2023 12:06:47 +0000
Message-ID: <193736.rc1285209195@nixpkgs.nixlore.dev>
In-Reply-To: <193736.patch.b3c2f45da0a3@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev> <193736.patch.b3c2f45da0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736#discussion_r1285209195
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/livekit/cli.nix b/pkgs/servers/livekit/cli.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "livekit-cli";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "livekit";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-euA+MDCqUTAJ4X9D+XQWAs8HKnWOh+KclTdpoQHGADk=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
