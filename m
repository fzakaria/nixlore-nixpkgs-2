From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build more Vulkan drivers on aarch64-linux
Date: Wed, 09 Nov 2022 14:32:55 +0000
Message-ID: <200356.rc1018015813@nixpkgs.nixlore.dev>
In-Reply-To: <200356.patch.952dbf0a4aea@nixpkgs.nixlore.dev>
References: <200356@nixpkgs.nixlore.dev> <200356.patch.952dbf0a4aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200356#discussion_r1018015813
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -7,7 +7,8 @@
>  , libglvnd, libunwind
>  , vulkan-loader, glslang
>  , galliumDrivers ? ["auto"]
> -, vulkanDrivers ? ["auto"]
> +# upstream Mesa defaults to only enabling swrast (aka lavapipe) on aarch64 for some reason, so force building the others
> +, vulkanDrivers ? if (stdenv.isLinux && stdenv.isAarch64) then [ "swrast" "broadcom" "freedreno" "panfrost" ] else [ "auto" ]

It will be easier to maintain if you use `[ "auto" "broadcom" "freedreno" "panfrost" ]`.

PS: A while ago, I added a list of [default drivers](https://nixos.wiki/wiki/Mesa#Default_drivers) in the NixOS Wiki, that explains what "auto" covers. It's worth also mentioning (for future readers) that `zink`, `virgl` and `virtio-experimental` are useful but disabled by default in all scenarios.
