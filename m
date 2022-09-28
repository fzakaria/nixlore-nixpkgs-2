From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use attrname from nodes to refer to machines
Date: Wed, 28 Sep 2022 10:10:14 +0000
Message-ID: <181482.rc982213069@nixpkgs.nixlore.dev>
In-Reply-To: <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
References: <181482@nixpkgs.nixlore.dev> <181482.patch.998380da7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181482#discussion_r982213069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -83,10 +83,9 @@ rec {
>              "nixos-test-driver-${testName}";
>  
>        vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
> -      vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
>  
>        nodeHostNames = let
> -        nodesList = map (c: c.config.system.name) (lib.attrValues nodes);

This line has moved to `nixos/lib/testing/driver.nix`.
