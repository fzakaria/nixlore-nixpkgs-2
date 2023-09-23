From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Sat, 23 Sep 2023 11:43:12 +0000
Message-ID: <256866.rc1334974656@nixpkgs.nixlore.dev>
In-Reply-To: <256866.patch.ea9254a5a589@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev> <256866.patch.ea9254a5a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#discussion_r1334974656
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -816,7 +816,8 @@ in {
>    tor = handleTest ./tor.nix {};
>    traefik = handleTestOn ["aarch64-linux" "x86_64-linux"] ./traefik.nix {};
>    trafficserver = handleTest ./trafficserver.nix {};
> -  transmission = handleTest ./transmission.nix {};
> +  transmission = handleTest ./transmission.nix { transmission = pkgs.transmission; };
> +  transmission_4 = handleTest ./transmission.nix { transmission = pkgs.transmission_4; };

i am happy to drop this if people feel like there isn't much value
