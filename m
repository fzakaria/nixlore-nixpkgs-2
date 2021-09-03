From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Fri, 03 Sep 2021 13:57:36 +0000
Message-ID: <130872.rc701913270@nixpkgs.nixlore.dev>
In-Reply-To: <130872.rc679331795@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev> <130872.rc679331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#discussion_r701913270
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20982,12 +20982,17 @@ in
> [...]
> +        kernelPatches = [
> +          kernelPatches.bridge_stp_helper
> +          kernelPatches.request_key_helper
> +        ];
> +      };
> +    in if linux_latest.kernelAtLeast linux_testing.version
> +    then linux_latest
> +    else linux_testing;

To be frank, that's even worse.

Just inline it please.
