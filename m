From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] python3Packages.pillow: add patch for CVE-2022-45198, test for CVE-2022-45199
Date: Sun, 20 Nov 2022 22:40:29 +0000
Message-ID: <202062.rc1027366263@nixpkgs.nixlore.dev>
In-Reply-To: <202062.rc1027325169@nixpkgs.nixlore.dev>
References: <202062@nixpkgs.nixlore.dev> <202062.rc1027325169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202062#discussion_r1027366263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -22,6 +24,51 @@ import ./generic.nix (rec {
> [...]
> +      ];
> +      hash = "sha256-P63rLbY2AOEXVDcOCUzwHRH8JmgieAIfGgiXPK7P4O0=";
> +    })
> +  ];
> +
> +  # patching mechanism doesn't work with binary files, but the commits contain
> +  # example images needed for the accompanying tests, so invent our own mechanism
> +  # to put these in place

How about we just skip those tests?
