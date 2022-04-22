From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Fri, 22 Apr 2022 10:25:54 +0000
Message-ID: <169613.rc856068087@nixpkgs.nixlore.dev>
In-Reply-To: <169613.rc855656305@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev> <169613.rc855656305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#discussion_r856068087
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +in {
> +  options.systemd.oomd = {
> +    enable = lib.mkEnableOption "the systemd-oomd OOM killer" // { default = true; };
> +
> +    enableRootSlice = lib.mkEnableOption "oomd on the root slice (-.slice)";
> +    enableSystemSlice = lib.mkEnableOption "oomd on the system slice (system.slice)";
> +    enableUserServices = lib.mkEnableOption "oomd on all user services (user@.service)";

The the comment by @QuantMint. I'd enable it for the system slice on my servers but for now I think it's better for the killer to be opt-in.

Fedora's defaults are `enableRootSlice = true` and `enableUserServices = true`
