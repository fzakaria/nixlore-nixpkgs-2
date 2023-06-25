From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 21:46:34 +0000
Message-ID: <234311.rc1241296562@nixpkgs.nixlore.dev>
In-Reply-To: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241296562
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -251,6 +259,15 @@ in {
> [...]
> +    linux_rust = pkgs.linux_latest.override {
> +      structuredExtraConfig = with lib.kernel; {
> +        RUST = yes;
> +        GCC_PLUGINS = no;
> +        SAMPLES = yes;
> +        SAMPLES_RUST = yes;
> +      };
> +    };

Can we just enable it unconditionally?  We're going to want to soon enough anyway, and I'd rather not add more kernel variants.
