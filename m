From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: apply patch to prevent SIGILL on aarch64
Date: Sat, 20 Mar 2021 09:43:55 +0000
Message-ID: <117004.rc598089552@nixpkgs.nixlore.dev>
In-Reply-To: <117004.rc598056276@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev> <117004.rc598056276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004#discussion_r598089552
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,6 +116,15 @@ stdenv.mkDerivation rec {
>      sha256 = "14jxh0v3jfbw4mfjx4mcz4dd51lyq7pqvh9k8dg94539ypzjr2lj";
>    };
>  
> +  # remove this when updating from 0.3.13

Thanks for the suggestions. I agree with this except for this small detail:

You changed the version number in the comment to `0.3.14`

`0.3.13` is the release we have currently.

`0.3.14` was released a a few days ago. It would most likely already have a fix for this, but there is an important unrelated regression in that release. So we probably shouldn't take that regressed release now, but either merge this or wait for a new release that also fixes the regression.
