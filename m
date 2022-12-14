From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.8.2 -> 2022.11.1, add tests and additional platforms
Date: Wed, 14 Dec 2022 00:32:20 +0000
Message-ID: <189787.rc1047889543@nixpkgs.nixlore.dev>
In-Reply-To: <189787.rc1047833030@nixpkgs.nixlore.dev>
References: <189787@nixpkgs.nixlore.dev> <189787.rc1047833030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189787#discussion_r1047889543
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -17,22 +17,42 @@ buildGoModule rec {
> [...]
> +    # Workaround for: icmp_posix_test.go:28: socket: permission denied
> +    substituteInPlace "ingress/icmp_posix_test.go" \
> +      --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
>    '';
>  
>    doCheck = !stdenv.isDarwin;
>  
> +  passthru.tests = callPackage ./tests.nix { inherit version; };

makes sense, added your suggestion
