From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyperkitty: 1.3.3 -> 1.3.4
Date: Sat, 17 Apr 2021 17:45:10 +0000
Message-ID: <119680.rc615282886@nixpkgs.nixlore.dev>
In-Reply-To: <119680.rc615265211@nixpkgs.nixlore.dev>
References: <119680@nixpkgs.nixlore.dev> <119680.rc615265211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119680#discussion_r615282886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/lock.nix b/pkgs/development/python-modules/flufl/lock.nix
> @@ -1,13 +1,22 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0nzzd6l30ff6cwsrlrb94xzfja4wkyrqv3ydc6cz0hdbr766mmm8";
> +    sha256 = "1bnapkg99r6mixn3kh314bqcfk8q54y0cvhjpj87j7dhjpsakfpz";
> +  };
> +
> +  propagatedBuildInputs = [ atpublic psutil ];
> +  checkInputs = [ pytest ];

Because setuptools test will no longer be called in some future and upstream does need to support this method otherwise it will fail silently.
