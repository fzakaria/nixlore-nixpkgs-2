From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.flet: fix out of the box experience
Date: Mon, 28 Aug 2023 16:17:28 +0000
Message-ID: <251877.rc1307639299@nixpkgs.nixlore.dev>
In-Reply-To: <251877.rc1307486305@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev> <251877.rc1307486305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877#discussion_r1307639299
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flet-client-flutter/default.nix b/pkgs/applications/misc/flet-client-flutter/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "flet-dev";
> +    repo = "flet";
> +    rev = "v${version}";
> +    hash = { # avoid stale hashes after a update
> +      "0.7.4" = "sha256-HUT3+Pvys3VI5oHnCTe2JTUyusq8t2890cj2pbf3e6s=";
> +    }.${version} or "sha256:${lib.fakeSha256}";

Solved

I am now using the src from the flutter program as base. When the flutter program is updated both python libraries are updated by consequence.
