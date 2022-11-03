From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build on darwin
Date: Thu, 03 Nov 2022 15:06:32 +0000
Message-ID: <199223.rc1013032245@nixpkgs.nixlore.dev>
In-Reply-To: <199223.patch.7a222ffee317@nixpkgs.nixlore.dev>
References: <199223@nixpkgs.nixlore.dev> <199223.patch.7a222ffee317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199223#discussion_r1013032245
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -9,7 +9,7 @@
>  , galliumDrivers ? ["auto"]
>  , vulkanDrivers ? ["auto"]
>  , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" ]
> -, vulkanLayers ? [ "device-select" "overlay" ]
> +, vulkanLayers ? lib.optionals stdenv.isLinux [ "device-select" "overlay" ]

Could you explain what this does and why it fixes the darwin build (and ideally add that to the commit message)?

Is this really linux-specific or just a not-darwin thing?
