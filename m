From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Wed, 03 Jun 2020 07:06:48 +0000
Message-ID: <89376.rc434351671@nixpkgs.nixlore.dev>
In-Reply-To: <89376.patch.4e13b111c95c@nixpkgs.nixlore.dev>
References: <89376@nixpkgs.nixlore.dev> <89376.patch.4e13b111c95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376#discussion_r434351671
X-GitHub-Login: Mic92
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

```suggestion
  checkInputs = [ faker mock nose pytestCheckHook ];
```
