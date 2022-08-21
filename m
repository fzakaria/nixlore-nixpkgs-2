From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Sun, 21 Aug 2022 02:35:34 +0000
Message-ID: <181972.rc950776241@nixpkgs.nixlore.dev>
In-Reply-To: <181972.patch.1d143536d38e@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev> <181972.patch.1d143536d38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#discussion_r950776241
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -77,5 +77,8 @@ buildPythonPackage rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ cmcdragonkai rakesh4g ];
>      platforms = platforms.linux;
> +    # Scikit-image 0.19 update broke API, see https://github.com/scikit-image/scikit-image/releases/tag/v0.19.0
> +    # and https://github.com/scikit-image/scikit-image/issues/6093
> +    broken = (builtins.compareVersions scikitimage.version "0.18.3" == 1);

```suggestion
    broken = lib.versionAtLeast scikitimage.version "0.19";
```
