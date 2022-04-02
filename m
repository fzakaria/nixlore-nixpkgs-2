From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 10:38:22 +0000
Message-ID: <166537.rc841060720@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r841060720
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -1,17 +1,60 @@
> [...]
> +  /*
> +    Looks a bit ugly but makes version update in the update script using sed
> +    much easier
> +  */
> +  graalvm11-ce-release-version = "22.0.0.2";
> +  graalvm17-ce-release-version = "22.0.0.2";
> +  graalvm11-ce-dev-version = "22.2.0-dev-20220401_1942";
> +  graalvm17-ce-dev-version = "22.2.0-dev-20220401_1942";

Minor nitpick but I think we can just pass this values directly to the `mkGraal` function now. There is no more unnecessary repetition and I think it makes easier to understand which version is being used where.
