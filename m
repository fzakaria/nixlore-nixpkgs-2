From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 00:51:10 +0000
Message-ID: <115016.rc586926194@nixpkgs.nixlore.dev>
In-Reply-To: <115016.patch.c7b6d1a466a9@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev> <115016.patch.c7b6d1a466a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#discussion_r586926194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
> @@ -1,22 +1,43 @@
> [...]
>      rev = version;
> -    sha256 = "1sgbw9yldf81phwx6pbvqg9sp767whxymyj0ca9pwx1r6ipr080h";
> +    sha256 = "0jp2x7fgg1shgr1fx296rni00lmjjmjgg141giljzizgd04dwgy3";
>    };
>  
> +  postPatch = ''
> +    # we don't have pytest-error-for-skips packaged
> +    sed -i "s/--error-for-skips//" pytest.ini

```suggestion
    substituteInPlace pytest.ini --replace '--error-for-skips' ""
```
