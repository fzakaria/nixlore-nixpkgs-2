From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 19:12:59 +0000
Message-ID: <257525.rc1370705171@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1370565097@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1370565097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370705171
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clevis.nix b/nixos/tests/clevis.nix
> @@ -0,0 +1,440 @@
> [...]
> +              matchConfig.Name = [ "en*" "eth*" ];
> +              DHCP = "no";
> +              address = [ "192.168.1.1/24" ];
> +              linkConfig.RequiredForOnline = true;
> +              networkConfig.IPv6PrivacyExtensions = "kernel";
> +            };
> +          };
> +        };

It does not, but having the installer with a configuration very close to the machine it is installing is helping a lot to reduce the amount of dependencies to list into `system.extraDependencies`, which are actually very painful to find.
