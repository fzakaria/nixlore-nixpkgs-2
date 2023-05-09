From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] powerdns-admin: 0.3.0 -> 0.4.1
Date: Tue, 09 May 2023 13:01:11 +0000
Message-ID: <227642.rc1188563010@nixpkgs.nixlore.dev>
In-Reply-To: <227642.patch.d0d2104a0150@nixpkgs.nixlore.dev>
References: <227642@nixpkgs.nixlore.dev> <227642.patch.d0d2104a0150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227642#discussion_r1188563010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captcha/default.nix b/pkgs/development/python-modules/captcha/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-KuXo2qxPFkm1ezQyi8xFumkbXHB/xvvdAW4hOuzpqLg=";
> +  };
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  nativeCheckInputs = [ nose ];

Define an explicit `checkPhase`, so we're not relying on `python setup.py test`, which is deprecated.

https://github.com/lepture/captcha/blob/master/tox.ini#L9
