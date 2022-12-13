From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.8.2 -> 2022.11.1, add tests and additional platforms
Date: Tue, 13 Dec 2022 22:55:16 +0000
Message-ID: <189787.rc1047833030@nixpkgs.nixlore.dev>
In-Reply-To: <189787.patch.91ccc070208d@nixpkgs.nixlore.dev>
References: <189787@nixpkgs.nixlore.dev> <189787.patch.91ccc070208d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189787#discussion_r1047833030
X-GitHub-Login: Mindavi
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

Everything looks good other than this; I am not sure if this is the right pattern, hopefully someone else can shed some light on that. It probably is good though.
