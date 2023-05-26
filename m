From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythonefl: broken only with python 3.11
Date: Fri, 26 May 2023 08:21:35 +0000
Message-ID: <231956.rc1206410446@nixpkgs.nixlore.dev>
In-Reply-To: <231956.rc1205917246@nixpkgs.nixlore.dev>
References: <231956@nixpkgs.nixlore.dev> <231956.rc1205917246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231956#discussion_r1206410446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
> @@ -48,6 +48,8 @@ buildPythonPackage rec {
>      platforms = platforms.linux;
>      license = with licenses; [ gpl3 lgpl3 ];
>      maintainers = with maintainers; [ matejc ftrvxmtrx ] ++ teams.enlightenment.members;
> -    broken = true;
> +    # The generated files in the tarball aren't compatible with python 3.11
> +    # See https://sourceforge.net/p/enlightenment/mailman/message/37794291/
> +    broken = python.pythonAtLeast "3.11";

```
disable = python at least "3.11";
```

Just ripgrep the code and you'll find some examples :)
