From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 13 Jun 2021 13:28:03 +0000
Message-ID: <125973.rc650526880@nixpkgs.nixlore.dev>
In-Reply-To: <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r650526880
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -87,10 +90,101 @@ rec {
> [...]
> +            "nixos-test-driver-${testName}";
> +
> +      vlans = map (m: m.config.virtualisation.vlans) (lib.attrValues nodes);
> +      vms = map (m: m.config.system.build.vm) (lib.attrValues nodes);
> +
> +      dynamicSymbols = (
> +        map (c: c.config.system.name) (lib.attrValues nodes)
> +      );

i was a bit irritated why the outer parentheses are here because it's not done like this in other lines of code
