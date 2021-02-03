From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numpy: 1.19.4 -> 1.20.1
Date: Wed, 03 Feb 2021 18:08:11 +0000
Message-ID: <111671.rc569634302@nixpkgs.nixlore.dev>
In-Reply-To: <111671.patch.83770cf16a06@nixpkgs.nixlore.dev>
References: <111671@nixpkgs.nixlore.dev> <111671.patch.83770cf16a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111671#discussion_r569634302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -3,25 +3,39 @@
> [...]
>      sha256 = "oDNKGALmTWVgIsO/q1anP71r9LEpg0PzaIryFRgQu98=";
>    };
>  
> +  patches = [
> +    # This patch fixes compatibility with numpy 1.20. It was merged before 0.24.1 was released,
> +    # but for some reason was not included in the 0.24.1 release tarball.
> +    (fetchpatch {
> +      url = "https://github.com/scikit-learn/scikit-learn/pull/19101/commits/e7ef22c3ba2334cb3b476e95d7c083cf6b48ce56.patch";

```suggestion
      url = "https://github.com/scikit-learn/scikit-learn/commit/e7ef22c3ba2334cb3b476e95d7c083cf6b48ce56.patch";
```
