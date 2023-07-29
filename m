From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sat, 29 Jul 2023 13:46:45 +0000
Message-ID: <245704.rc1278302865@nixpkgs.nixlore.dev>
In-Reply-To: <245704.patch.5199d089980b@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.patch.5199d089980b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1278302865
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -12,17 +12,14 @@
>  , wayland-scanner
>  , wayland
>  , wayland-protocols
> -, wlroots_0_16
> +, wlroots

We decided (IIRC) that we want to keep explicitly referencing wlroots versions (i.e., `wlroots_0_*` instead of `wlroots`) since there is no stable wlroots release yet and each new version comes with breaking changes so the packages do actually (almost) all depend on a specific `wlroots` version.
You can move this part to `all-packages.nix` though (probably preferable?), if you want ;)
