From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 21:52:58 +0000
Message-ID: <234311.rc1241297404@nixpkgs.nixlore.dev>
In-Reply-To: <234311.rc1241296562@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.rc1241296562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1241297404
X-GitHub-Login: yu-re-ka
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

Sure, added it to common-config.nix. Currently (6.3) only x86_64 is supported.
