From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 01:16:36 +0000
Message-ID: <258995.rc1456698913@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1456698913
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  ruby,
> +  inkscape,
> +  xorg,
> +  cursorsConf ? null, # If set to a string, overwrites contents of './cursors.conf'
> +}:
> +with lib;

Filewide `with lib;` statement can be somewhat regarded as an antipattern. I do not think `lib` is used enough here to warrant it. No hard requirement though.
