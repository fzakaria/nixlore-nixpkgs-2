From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Sat, 29 Apr 2023 07:52:15 +0000
Message-ID: <226447.rc1181012727@nixpkgs.nixlore.dev>
In-Reply-To: <226447.patch.e7c6fb0f8648@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev> <226447.patch.e7c6fb0f8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#discussion_r1181012727
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
> @@ -12,8 +12,7 @@ runCommand (radian.name + "-wrapper") {
>    preferLocalBuild = true;
>    allowSubstitutes = false;
>  
> -  buildInputs = [ radian ] ++ recommendedPackages ++ packages
> -    ++ lib.optional wrapR R;
> +  buildInputs = [ R radian ] ++ recommendedPackages ++ packages;

Is it still necessary to have R as part of buildInputs?
