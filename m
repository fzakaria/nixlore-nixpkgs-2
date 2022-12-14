From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.awkward: 1.10.2 -> 2.0.0
Date: Wed, 14 Dec 2022 06:07:11 +0000
Message-ID: <205965.rc1048054491@nixpkgs.nixlore.dev>
In-Reply-To: <205965.patch.3018e5d392b1@nixpkgs.nixlore.dev>
References: <205965@nixpkgs.nixlore.dev> <205965.patch.3018e5d392b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205965#discussion_r1048054491
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -15,32 +16,42 @@
> [...]
> +    hash = "sha256-3i6AUQKKWu5KOtfLdLK2LpgkHyiqG30Eiyy6OH4fjUY=";
>    };
>  
> +  # ERROR: Unknown config option: timeout
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "timeout = 600" ""
> +  '';

Do the tests work after adding `pytest-timeout` to `checkInputs` instead of replacing this option?
