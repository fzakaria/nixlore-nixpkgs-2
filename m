From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 07:25:59 +0000
Message-ID: <184511.rc964480037@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338288@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r964480037
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +
> +  postPatch = ''
> +    # The package seems to work with pyee 9 as well, which is what nixpkgs has packaged.
> +    substituteInPlace meta.yaml --replace "- pyee ==8.1.0" ""
> +    substituteInPlace setup.py \
> +        --replace '"pyee==8.1.0",' "" \
> +        --replace '"setuptools-scm==6.3.2",' "" \
> +        --replace '"websockets==10.1",' ""

Good question 🙈 It seems to be some sort of configuration file for Conda builds, and I guess @techknowlogick patched them both. Not sure if it's actually required.

I'm with you on not removing the requirements, but not so much about the wildcard. The only reason we're patching in the first place is because the version in nixpkgs is already higher than the one in setup.py, so I'd say that's something that can be addressed when updating this package.
