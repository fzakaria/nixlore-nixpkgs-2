From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yaramod: init at 3.12.2
Date: Tue, 07 Feb 2023 19:23:45 +0000
Message-ID: <211504.rc1099100032@nixpkgs.nixlore.dev>
In-Reply-To: <211504.rc1098994183@nixpkgs.nixlore.dev>
References: <211504@nixpkgs.nixlore.dev> <211504.rc1098994183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211504#discussion_r1099100032
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    hash = "sha256-O3bkexUBa+gfiJEM6KSR8y/iVqHqlCFmz/9EghxdIpw=";
> +  };
> +  json = fetchFromGitHub {
> +    owner = "nlohmann";
> +    repo = "json";
> +    rev = "refs/tags/v3.9.1";
> +    hash = "sha256-THordDPdH2qwk6lFTgeFmkl7iDuA/7YH71PTUe6vJCs=";
> +  };

Honestly, not sure about pybind11. I tested it earlier and it was broken with nixpkgs vesion of pybind11. Now I've changed it to the nixpkgs version, and it passes all my tests (and the included pytest tests). So probably I was confused/tested a wrong version.

For json I didn't know how to get the "single header include" for it, but found an example in another package from nixpkgs, so I replaced that.
