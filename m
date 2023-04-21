From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Fri, 21 Apr 2023 22:33:44 +0000
Message-ID: <164515.rc1174201807@nixpkgs.nixlore.dev>
In-Reply-To: <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r1174201807
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "python-ifcfg";
> +    rev = "releases/${version}";
> +    hash = "sha256-j621Yx/LjLaHPZ1N95cUSGxl0qESISS+HeQJRETLeoo=";
> +  };
> +
> +  propagatedBuildInputs = [ iproute2 ];
> +
> +  checkInputs = with python3Packages; [ nose mock iproute2 ];

This should be `nativeCheckInputs`.
