From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 13:44:30 +0000
Message-ID: <179467.rc909653867@nixpkgs.nixlore.dev>
In-Reply-To: <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909653867
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "fastly";
> +    repo = "cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-pMe9hsjxJ4zyzupUWWU2tc5sJb9xhIIdG/Xjh2d7XtY=";
> +    # The git commit is part of the `fastly version` original output;
> +    # leave that output the same in nixpkgs.

please just keep a comment that explains it's important delete `.git`

someone could see `leaveDotGit` & deleting `.git` and not understand why we get rid of it

not a big deal though its mostly self explanatory
