From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 16 Nov 2020 00:05:59 +0000
Message-ID: <103941.rc523835198@nixpkgs.nixlore.dev>
In-Reply-To: <103941.patch.7769e4629b54@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.patch.7769e4629b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r523835198
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  disabled = pythonOlder "3.5.0";
> +
> +  buildInputs = [ python3 ];
> +  propagatedBuildInputs = [ libnest2d sip clipper ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  CLIPPER_PATH = "${clipper.out}";
> +

The installation prefix problem has been previously solved in libarcus: https://github.com/NixOS/nixpkgs/blob/37379c0215c2f9296db7189cef2bdc74c6af2138/pkgs/development/python-modules/libarcus/default.nix#L22-L24
