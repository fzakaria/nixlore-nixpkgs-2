From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Tue, 13 Jun 2023 14:29:13 +0000
Message-ID: <234311.rc1228225367@nixpkgs.nixlore.dev>
In-Reply-To: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1228225367
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1039,6 +1039,13 @@ let
>      } // optionalAttrs (versionAtLeast version "5.4" && stdenv.hostPlatform.system == "x86_64-linux") {
>        CHROMEOS_LAPTOP = module;
>        CHROMEOS_PSTORE = module;
> +    } // optionalAttrs (versionAtLeast version "6.3" && (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux")) {
> +      GCC_PLUGINS = no;

Why do we drop this now, is this incompatible with Rust?
