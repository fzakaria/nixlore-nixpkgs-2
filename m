From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:05:26 +0000
Message-ID: <231065.rc1368995060@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.f13a5196fc6d@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.f13a5196fc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1368995060
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fastnetmon-advanced.nix b/nixos/tests/fastnetmon-advanced.nix
> @@ -0,0 +1,65 @@
> [...]
> +            };
> +          }
> +        '';
> +      };
> +    };
> +    fnm = { ... }: {
> +      networking.firewall.allowedTCPPorts = [ 179 ];
> +      services.fastnetmon-advanced = {

the test currently doesn't test for stuff from `enableAdvancedTrafficPersistence` which you are likely using in prod so testing the option would probably be a nice touch.
