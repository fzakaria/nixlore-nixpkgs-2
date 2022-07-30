From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Sat, 30 Jul 2022 01:15:34 +0000
Message-ID: <183052.rc933702400@nixpkgs.nixlore.dev>
In-Reply-To: <183052.rc933487143@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev> <183052.rc933487143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#discussion_r933702400
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    ++ etree-tf;
> +  };
> +
> +  pythonImportsCheck = [
> +    "etils"
> +  ];
> +
> +  doCheck = false;

oops, it was because the checks depend on `mediapy`. Since this is now merged in https://github.com/NixOS/nixpkgs/pull/183864, I've updated with this dependency and removed `doCheck = false` (also had to patch to skip a handful of failing tests)
