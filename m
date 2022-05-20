From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Fri, 20 May 2022 12:44:45 +0000
Message-ID: <165354.rc878105231@nixpkgs.nixlore.dev>
In-Reply-To: <165354.rc864739531@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev> <165354.rc864739531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#discussion_r878105231
X-GitHub-Login: SuperSandro2000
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

Thats not great. It should at least eval on any platform otherwise you can't check if your changes on break evaluation for another platform.
