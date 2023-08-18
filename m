From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kns: init at unstable-2023-04-25
Date: Fri, 18 Aug 2023 14:09:21 +0000
Message-ID: <249810.rc1298498931@nixpkgs.nixlore.dev>
In-Reply-To: <249810.patch.23434b89f902@nixpkgs.nixlore.dev>
References: <249810@nixpkgs.nixlore.dev> <249810.patch.23434b89f902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249810#discussion_r1298498931
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "kns";
> +  version = "unstable-2023-04-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "blendle";
> +    repo = "kns";
> +    rev = "86502949c31432bd95895cfb26d1c5893c533d5c";
> +    sha256 = "sha256-8AR/fEKPAfiKCZrp/AyJo3Ic8dH7SfncYZSdQA2GywQ=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
