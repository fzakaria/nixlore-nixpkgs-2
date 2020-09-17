From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Thu, 17 Sep 2020 19:43:01 +0000
Message-ID: <98151.rc490517908@nixpkgs.nixlore.dev>
In-Reply-To: <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r490517908
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -4,33 +4,22 @@
>  , pytest
>  , fetchpatch
>  , glibcLocales
> +, pythonOlder
> +, importlib-resources

Remove unused fetchpatch
I tend to sort the arguments into something like:

```
, builders
, pythonPackages
, checkInputs
```

```suggestion
, pythonOlder
, glibcLocales
, importlib-resources
, pytestCheckHook
```
