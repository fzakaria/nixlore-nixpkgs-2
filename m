From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Wed, 21 Oct 2020 10:02:42 +0000
Message-ID: <101063.rc509151602@nixpkgs.nixlore.dev>
In-Reply-To: <101063.rc507845613@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev> <101063.rc507845613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#discussion_r509151602
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysychonaut/default.nix b/pkgs/development/python-modules/pysychonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace "bs4" "beautifulsoup4"
> +  '';
> +
> +  propagatedBuildInputs = [ requests requests-cache beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pysychonaut" ];
> +

Upstream does not contain unit tests either, that's why I already used `pythonImportsCheck`.
