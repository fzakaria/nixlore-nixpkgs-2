From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk18: init at 18+37
Date: Fri, 05 Aug 2022 03:08:40 +0000
Message-ID: <165354.rc938405567@nixpkgs.nixlore.dev>
In-Reply-To: <165354.rc864739531@nixpkgs.nixlore.dev>
References: <165354@nixpkgs.nixlore.dev> <165354.rc864739531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165354#discussion_r938405567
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

> I don't think we put too many expectations on the evaluation of packages if they're not checked on hydra / ofborg

Especially important to:
1. Help reviewers be more effective, since they can rely on ofborg builds and focus on other aspects of the PR.
2. Help contributors get faster signal on their PRs, and have a higher confidence that their code is good if the build is green.
