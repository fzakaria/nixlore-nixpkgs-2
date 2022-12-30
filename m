From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Fri, 30 Dec 2022 21:32:43 +0000
Message-ID: <208380.rc1059524852@nixpkgs.nixlore.dev>
In-Reply-To: <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1059524852
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  installPhase = lib.concatStrings (lib.imap0 (i: package: ''
> +    cd $buildDir/extractedzip-${toString i}
> +
> +    # Most Android Zip packages have a root folder, but some don't. We unpack
> +    # the zip file in a folder and we try to discover whether it has a single root
> +    # folder. If this is the case, we adjust the current working folder.
> +    if [ "$(find . -mindepth 1 -maxdepth 1 -type d | wc -l)" -eq 1 ]

`if [ "$(find . -mindepth 1 -maxdepth 1 -type d | wc -l)" -eq 1 ]; then` (keep it on one line)
