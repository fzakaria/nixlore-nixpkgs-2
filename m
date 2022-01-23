From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sun, 23 Jan 2022 21:09:50 +0000
Message-ID: <151919.rc790331433@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775007629@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775007629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790331433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +};
> +in stdenv.mkDerivation {
> +  pname = "gt";
> +  version = "2021-09-30";
> +  src = repo + "/source";
> +  preConfigure = ''
> +    cmakeFlagsArray+=("-DBASH_COMPLETION_COMPLETIONSDIR=$out/share/bash-completions/completions")
> +  '';

The string has no quoting issues and bash arrays should only be used if it can't be done with nix.
