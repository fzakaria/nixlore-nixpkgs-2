From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Sun, 27 Aug 2023 18:49:12 +0000
Message-ID: <248866.rc1306706935@nixpkgs.nixlore.dev>
In-Reply-To: <248866.rc1306706696@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev> <248866.rc1306706696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#discussion_r1306706935
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -40,6 +42,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      # Upstream uses versioningit to set the version
> +    sed -i "/versioningit >=/d" pyproject.toml
>      sed -i '/^name =.*/a version = "${version}"' pyproject.toml
>      sed -i "/dynamic =/d" pyproject.toml

Yes, you're right. At the same time, even though it's less efficient, I feel that keeping separate commands here is more readable. But this motivates me to look into whether we can handle versioningit better in general, thank you!
