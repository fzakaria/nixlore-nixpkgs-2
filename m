From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Thu, 07 Jul 2022 13:17:49 +0000
Message-ID: <179963.rc915862875@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc915329460@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc915329460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r915862875
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,45 +1,45 @@
> [...]
> +  versions = import ./version.nix;
>  
> -  # 11.1.4 is the last version which can be unpacked by undmg
> -  # See: https://github.com/matthewbauer/undmg/issues/9
> -  version = if stdenv.isLinux then "13.0.2" else "11.1.4";
>    nameApp = "JProfiler";
>  
> +in stdenv.mkDerivation (finalAttrs: rec {

There's no need to use it there. Take a look at [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/faircamp/default.nix#L33).
