From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Wed, 18 Aug 2021 22:43:19 +0000
Message-ID: <134627.rc691653071@nixpkgs.nixlore.dev>
In-Reply-To: <134627.rc691618632@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev> <134627.rc691618632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#discussion_r691653071
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +              "${openssl.src}"
> +    # Make dummy git repositories for cmake to detect.
> +    git init
> +    git config user.name "John Doe"
> +    git config user.email "JohnDoe@nixos.org"
> +    touch _NOTHING_
> +    git add _NOTHING_
> +    git commit -m "Convince build system we have git."

From my attempt the patch to do this is very large because it affects all the submodules too.
