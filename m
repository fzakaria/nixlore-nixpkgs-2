From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilex: init at 2.200
Date: Fri, 11 Aug 2023 20:19:31 +0000
Message-ID: <241666.rc1291742634@nixpkgs.nixlore.dev>
In-Reply-To: <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev> <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666#discussion_r1291742634
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lilex";
> +  version = "2.200";
> +
> +  src = fetchzip {
> +    url = "https://github.com/mishamyrt/Lilex/releases/download/${version}/Lilex.zip";
> +    sha256 = "sha256-MPQfqCMFMjcAlMos1o4bC+I+cvQYwr2TjI4Q03QeuaQ=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
