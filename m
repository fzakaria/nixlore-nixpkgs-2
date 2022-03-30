From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Wed, 30 Mar 2022 21:48:37 +0000
Message-ID: <165871.rc838995738@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc838686109@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc838686109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r838995738
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "'pytest-runner'," ""
> +  '';
> +
> +  propagatedBuildInputs = [ amazon-ion six ];
> +
> +  checkInputs = [ pytestCheckHook ];

I made a PR and went for the fetchpatch solution. Let me know if you prefer a patch in this repo instead.
