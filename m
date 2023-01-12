From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Thu, 12 Jan 2023 16:30:38 +0000
Message-ID: <210102.rc1068341499@nixpkgs.nixlore.dev>
In-Reply-To: <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1068341499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # https://stackoverflow.com/questions/61711186/where-does-host-operating-system-in-uname-c-comes-from
> +  # https://github.com/coreutils/gnulib/blob/master/m4/host-os.m4
> +  operatingSystem =
> +    if stdenv.buildPlatform.isLinux
> +    then "GNU/Linux"
> +    else if stdenv.buildPlatform.isDarwin
> +    then "Darwin" # darwin isn't in host-os.m4 so where does this come from?
> +    else "unknown";

Added this
