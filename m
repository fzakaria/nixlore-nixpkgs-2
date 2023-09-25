From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 19:25:12 +0000
Message-ID: <256884.rc1336302761@nixpkgs.nixlore.dev>
In-Reply-To: <256884.rc1335301228@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.rc1335301228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1336302761
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9593,6 +9593,10 @@ with pkgs;
>  
>    just = callPackage ../development/tools/just { };
>  
> +  justbuild = callPackage ../development/tools/build-managers/justbuild {
> +    stdenv = if stdenv.isAarch64 then gcc11Stdenv else stdenv;

I just found out, that this workaround is not needed any more, so it is removed.
