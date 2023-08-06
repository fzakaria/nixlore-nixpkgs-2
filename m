From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init livekit and livekit-cli
Date: Sun, 06 Aug 2023 12:07:17 +0000
Message-ID: <193736.rc1285209274@nixpkgs.nixlore.dev>
In-Reply-To: <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev> <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736#discussion_r1285209274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/livekit/default.nix b/pkgs/servers/livekit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "livekit";
> +  version = "1.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "livekit";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-O+nmPbh5msecYrMcXGzh+JmNXKjHt+M66yMYZ7LRDjc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
