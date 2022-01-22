From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sat, 22 Jan 2022 18:37:30 +0000
Message-ID: <151919.rc790171907@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775007629@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775007629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790171907
X-GitHub-Login: lheckemann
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

But unfortunately much more susceptible to quoting issues, which is why I generally use shell whenever it's not a fixed string.
