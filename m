From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Wed, 03 Jun 2020 07:09:21 +0000
Message-ID: <89376.rc434352834@nixpkgs.nixlore.dev>
In-Reply-To: <89376.rc434351671@nixpkgs.nixlore.dev>
References: <89376@nixpkgs.nixlore.dev> <89376.rc434351671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376#discussion_r434352834
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minio/default.nix b/pkgs/development/python-modules/minio/default.nix
> @@ -1,19 +1,37 @@
> [...]
> +    python-dateutil
> +    pytz
> +    urllib3
> +  ];
>  
> -  checkInputs = [ faker mock nose ];
> -  propagatedBuildInputs = [ urllib3 python-dateutil pytz future ];
> +  checkInputs = [ faker mock nose pytest ];

was holding out to see if i had to do some gnarly --ignore or -k arguments, but it works fine with just the vanilla invocation, i can change it
