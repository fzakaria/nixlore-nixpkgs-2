From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 18:12:58 +0000
Message-ID: <198678.rc1008905905@nixpkgs.nixlore.dev>
In-Reply-To: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev> <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#discussion_r1008905905
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "n0-computer";
> +    repo = "iroh";
> +    rev = "v${version}";
> +    sha256 = "sha256-hw9OTV+IE4TE3Ubtpw6HiUmapBYAKN33xgVA1siCgqM=";
> +  };
> +
> +  cargoPatches = [

If we go that route, I'd probably just ship the Cargo.lock in nixpkgs directly, and refer to it via https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file
