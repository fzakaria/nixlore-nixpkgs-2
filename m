From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 21 Aug 2023 12:21:18 +0000
Message-ID: <250020.rc1300036116@nixpkgs.nixlore.dev>
In-Reply-To: <250020.rc1299602371@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.rc1299602371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1300036116
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-n"
> +    "$NIX_BUILD_CORES"
> +  ];
> +
> +  doCheck = false;

Tests were disabled for the version 1.53.
https://github.com/NixOS/nixpkgs/blob/1e21c5807c4010c84c4628aab2af38a45c46c575/pkgs/development/tools/build-managers/conan/default.nix#L95

I tried to enable tests and skip some of them as it is done in the main conan package. But some tests are failing:
```
 38 failed, 3948 passed, 302 skipped, 3 xfailed, 32 warnings, 204 errors
 ```
 I could skip these 38 tests if it would be ok.
