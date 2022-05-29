From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix issue #175196, infinite recursion in pkgs/config.nix
Date: Sun, 29 May 2022 09:54:01 +0000
Message-ID: <175265.rc884243633@nixpkgs.nixlore.dev>
In-Reply-To: <175265.rc884236518@nixpkgs.nixlore.dev>
References: <175265@nixpkgs.nixlore.dev> <175265.rc884236518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175265#discussion_r884243633
X-GitHub-Login: roberth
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

Future proofing in https://github.com/NixOS/nixpkgs/pull/175274/files
