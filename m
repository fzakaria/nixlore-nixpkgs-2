From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Sat, 23 Sep 2023 11:35:18 +0000
Message-ID: <256866.rc1334973152@nixpkgs.nixlore.dev>
In-Reply-To: <256866.patch.ea9254a5a589@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev> <256866.patch.ea9254a5a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#discussion_r1334973152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -141,8 +142,14 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests = {
> +    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
> +    smoke-test = nixosTests.bittorrent;
> +  };
> +
>    meta = {
>      description = "A fast, easy and free BitTorrent client";
> +    mainProgram = (transmission.override { inherit enableQt enableGTK3 enableCli; }).meta.mainProgram;

We should not couple expressions for 4.x and 3.x to allow for independent evolution.
