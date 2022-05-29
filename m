From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix issue #175196, infinite recursion in pkgs/config.nix
Date: Sun, 29 May 2022 08:58:33 +0000
Message-ID: <175265.rc884236518@nixpkgs.nixlore.dev>
In-Reply-To: <175265.patch.523eb4a18106@nixpkgs.nixlore.dev>
References: <175265@nixpkgs.nixlore.dev> <175265.patch.523eb4a18106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175265#discussion_r884236518
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/config.nix b/pkgs/test/config.nix
> @@ -0,0 +1,21 @@
> [...]
> +          config = {
> +            permittedInsecurePackages =
> +              tempAllow pkgs.authy "2.1.0" [ "electron-9.4.4" ];
> +          };
> +        };
> +        # Allow with forgetting
> +        tempAllow = p: v: pa:
> +          lib.optionals (lib.assertMsg (p.version == v) "${p.name} is no longer at version ${v}, consider removing the tempAllow") pa;

@roberth I don't know exactly how this test is evalulated, but will this assert actually trip (and fail the test) when it doesn't hold? I have prepared a PR #175206 to bump authy to 2.2.0 (and remove the need for electron_9), and I wouldn't want this to immediately break when it gets merged.
