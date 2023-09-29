From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Fri, 29 Sep 2023 20:57:52 +0000
Message-ID: <256866.rc1341786682@nixpkgs.nixlore.dev>
In-Reply-To: <256866.rc1341749058@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev> <256866.rc1341749058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#discussion_r1341786682
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -141,8 +141,14 @@ stdenv.mkDerivation rec {
>      EOF
>    '';
>  
> +  passthru.tests = {
> +    apparmor = nixosTests.transmission_4; # starts the service with apparmor enabled
> +    smoke-test = nixosTests.bittorrent;

this is transmission_4, I assume we want to test transmission_4 here
