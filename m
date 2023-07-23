From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 18:10:20 +0000
Message-ID: <244010.rc1271538619@nixpkgs.nixlore.dev>
In-Reply-To: <244010.rc1271475252@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.rc1271475252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271538619
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetch9front/default.nix b/pkgs/build-support/fetch9front/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  { owner
> +  , repo
> +  , rev
> +  , protocol ? "git"
> +  , domain ? "git.9front.org"
> +  , name ? "source"
> +  , leaveDotGit ? false
> +  , deepClone ? false

Both of these essentially accomplish the same thing, if either of them are requested they result in the same behavior which is cloning the repo over git. Since the upstream server does not support shallow clones, if you request to leaveDotGit we also are required to a deep clone. If that makes sense.
