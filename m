From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.unittest2: mark as disabled for python310 and onwards
Date: Mon, 21 Nov 2022 01:24:34 +0000
Message-ID: <154264.rc1027395988@nixpkgs.nixlore.dev>
In-Reply-To: <154264.patch.846e43abc43c@nixpkgs.nixlore.dev>
References: <154264@nixpkgs.nixlore.dev> <154264.patch.846e43abc43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154264#discussion_r1027395988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unittest2/default.nix b/pkgs/development/python-modules/unittest2/default.nix
> @@ -9,6 +10,12 @@ buildPythonPackage rec {
>    version = "1.1.0";
>    pname = "unittest2";
>  
> +  # unittest2 has not been updated since 2015 and is no longer supported on
> +  # Python 3.10. `unittest2` is a compatability package between Python 2 and 3,
> +  # but it's relevance is dwinding as `python2Packages` is getting phased out
> +  # anyhow.
> +  disabled = !(pythonOlder "3.10");

```suggestion
  disabled = pythonAtLeast "3.10";
```
