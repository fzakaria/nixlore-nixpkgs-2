From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Fri, 05 Aug 2022 03:03:18 +0000
Message-ID: <165354.rc938403769@nixpkgs.nixlore.dev>
In-Reply-To: <165354.rc864739531@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev> <165354.rc864739531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#discussion_r938403769
X-GitHub-Login: uri-canva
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

Wouldn't you set the `system` anyway when testing evaluation for another platform, then `stdenv.hostPlatform` would show that?

Anyway I don't think we put too many expectations on the evaluation of packages if they're not checked on hydra / ofborg, and all the ofborg builds on the PR are green, so I think it's ok.
