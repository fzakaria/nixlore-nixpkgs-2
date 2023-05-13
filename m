From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: update, fix failing build
Date: Sat, 13 May 2023 21:35:24 +0000
Message-ID: <231177.rc1193040700@nixpkgs.nixlore.dev>
In-Reply-To: <231177.rc1191679716@nixpkgs.nixlore.dev>
References: <231177@nixpkgs.nixlore.dev> <231177.rc1191679716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231177#discussion_r1193040700
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,28 +9,36 @@
> [...]
> -  nativeBuildInputs = [ python3.pkgs.setuptools-scm sdcc ];
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools-scm
> +    sdcc
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "amaranth"

Thanks for the suggestion, after actually reading the source of these shell scripts' hooks, AFAICT adding a patch seems to be the way to go about this.
