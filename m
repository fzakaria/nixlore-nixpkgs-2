From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xnu: fix build on aarch64-darwin
Date: Fri, 08 Jul 2022 10:13:10 +0000
Message-ID: <179921.rc916674778@nixpkgs.nixlore.dev>
In-Reply-To: <179921.patch.fe63bc3b5de4@nixpkgs.nixlore.dev>
References: <179921@nixpkgs.nixlore.dev> <179921.patch.fe63bc3b5de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179921#discussion_r916674778
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -73,7 +84,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) ({
>      cat > sdk/usr/local/libexec/availability.pl <<EOF
>        #!$SHELL
>        if [ "\$1" == "--macosx" ]; then
> -        echo 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.11
> +        echo 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.11 10.12 10.13 10.14 10.15 11.0

Are we sure this causes no problems for x86_64-darwin, since that doesn't support any versions past 10.12?
