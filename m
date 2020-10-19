From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 01:00:39 +0000
Message-ID: <101034.rc507302829@nixpkgs.nixlore.dev>
In-Reply-To: <101034.rc507224120@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.rc507224120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507302829
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrus/default.nix b/pkgs/development/python-modules/hydrus/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    beautifulsoup4 html5lib lxml numpy opencv4 pillow psutil
> +    pyopenssl pyyaml requests send2trash service-identity twisted
> +    lz4 lzma pysocks matplotlib qtpy pyside2 
> +  ];
> +
> +  # tests require a graphical session
> +  doCheck = false;

While a dry `nosetest` run shows `68/90` failing, I can only manage to get 11 passing when excluding the failing tests/modules/whatever.
