From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Mon, 02 Nov 2020 18:59:03 +0000
Message-ID: <102503.rc516190467@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#discussion_r516190467
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12777,7 +12780,9 @@ in
>    libcCrossChooser = name:
>      # libc is hackily often used from the previous stage. This `or`
>      # hack fixes the hack, *sigh*.
> -    /**/ if name == "glibc" then targetPackages.glibcCross or glibcCross
> +    /**/ if name == "glibc" && targetPlatform.platform.name == "zero-gravitas"
> +                            then targetPackages.rmToolchain.libc or rmToolchain.libraries

Also a hack, could be done via overlay?
