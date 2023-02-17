From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:43:17 +0000
Message-ID: <213871.rc1110277358@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110261052@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110261052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110277358
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +    inherit config pkgs;
> +    licenseAccepted = true;
> +  };*/
> +
> +  # Otherwise, just use the in-tree androidenv:
> +  androidEnv = pkgs.callPackage ./.. {
> +    inherit config pkgs;
> +    licenseAccepted = true;

do you mean I have to remove it? Taking into account that this code will not be running in the CI as long as we removed `config.allowUnfree = true` from the test-suite. Therefore, in the end, this is an example that someone would run locally.
