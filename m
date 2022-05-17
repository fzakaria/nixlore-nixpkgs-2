From: "xeals" <xeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Tue, 17 May 2022 23:47:27 +0000
Message-ID: <165354.rc875357331@nixpkgs.nixlore.dev>
In-Reply-To: <165354.rc864739531@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev> <165354.rc864739531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#discussion_r875357331
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/18.nix b/pkgs/development/compilers/openjdk/darwin/18.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    aarch64-darwin = {
> +      arch = "aarch64";
> +      zuluVersion = "18.28.13";
> +      jdkVersion = "18.0.0";
> +      sha256 = "0ch4jp2d4pjvxbmbswvjwf7w2flajrvjg5f16ggiy80y8l0y15cm";
> +    };
> +  }."${stdenv.hostPlatform.system}";

With all respect, it a. doesn't get called for non-Darwin platforms, and b. is the same way that all OpenJDK derivations have done this. I can change it if required, but it seems unnecessary and out of line.

https://github.com/NixOS/nixpkgs/blob/992d767bfd0fefa33426d36342830b5d2588a132/pkgs/top-level/java-packages.nix#L51-L56
https://github.com/NixOS/nixpkgs/blob/a6b757a52bf2370540ffc2c0210e25e79b419a63/pkgs/top-level/java-packages.nix#L187-L193
