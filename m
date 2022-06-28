From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Tue, 28 Jun 2022 09:00:50 +0000
Message-ID: <179159.rc908227025@nixpkgs.nixlore.dev>
In-Reply-To: <179159.rc908146056@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.rc908146056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r908227025
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
> @@ -35,8 +35,7 @@ buildPythonPackage rec {
>      trio
>      trio-websocket
>      urllib3
> -  ] ++ urllib3.optional-dependencies.secure

I think it's a wrong requirement, selenium does not use pyopenssl (https://github.com/SeleniumHQ/selenium/search?q=pyopenssl)

According to https://urllib3.readthedocs.io/en/latest/reference/contrib/pyopenssl.html, if pyopenssl is used, there should be some code like:

```
try:
    import urllib3.contrib.pyopenssl
    urllib3.contrib.pyopenssl.inject_into_urllib3()
except ImportError:
    pass
```
