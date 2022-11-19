From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Sat, 19 Nov 2022 21:40:47 +0000
Message-ID: <201803.rc1027146806@nixpkgs.nixlore.dev>
In-Reply-To: <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1027146806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-cAn4Hty5f/RsCnUA59CxtGrhRgzVyaHe5PuQOM6lwEQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cfn-flip
> +  ] ++
> +  lib.lists.optional (pythonOlder "3.8")
> +    typing-extensions;

```suggestion
  ] ++ lib.lists.optionals (pythonOlder "3.8") [
    typing-extensions
  ];
```
