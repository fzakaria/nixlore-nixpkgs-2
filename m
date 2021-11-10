From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Wed, 10 Nov 2021 21:20:30 +0000
Message-ID: <145183.rc746993897@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#discussion_r746993897
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -28,10 +28,12 @@ import ./make-test-python.nix ({pkgs, ...}: {
>                DHCPServer = true;
>                Address = "10.0.0.1/24";
>              };
> -            dhcpServerConfig = {
> -              PoolOffset = 100;
> -              PoolSize = 1;
> -            };

This would remove the testing of dynamic leases.

It might be worth keeping this dynamic lease test, and creating a separate test for static leases?
