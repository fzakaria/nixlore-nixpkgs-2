From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imantics: init at 0.1.12
Date: Tue, 03 Nov 2020 07:24:40 +0000
Message-ID: <102442.rc516464511@nixpkgs.nixlore.dev>
In-Reply-To: <102442.rc515828313@nixpkgs.nixlore.dev>
References: <102442@nixpkgs.nixlore.dev> <102442.rc515828313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102442#discussion_r516464511
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sphinx_rtd_theme
> +    lxml
> +    xmljson
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'opencv-python>=3'," ""

This is not intended behaviour. We have seen many application have `opencv-python` in requirements but fail to work when we try on nixos.
