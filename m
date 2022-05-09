From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 09:55:05 +0000
Message-ID: <172136.rc867839488@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867822619@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867822619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r867839488
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -34,139 +42,101 @@
> [...]
> +          bs = lib.versions.splitVersion v2;
> +          n  = lib.min (lib.length as) (lib.length bs);
> +      in lib.take n as == lib.take n bs;
> +
> +    compareVersions = v1: v2:
> +      let a = lib.versions.major v1.version;
> +          b = lib.versions.major v2.version;
> +      in lib.toInt a > lib.toInt b;

I don't seem to find them in `versions.nix`.
