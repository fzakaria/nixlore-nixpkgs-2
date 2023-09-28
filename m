From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mkosi: 15.2-pre -> 17.1 & fixes & optional boot with qemu
Date: Thu, 28 Sep 2023 12:09:49 +0000
Message-ID: <257671.rc1340032203@nixpkgs.nixlore.dev>
In-Reply-To: <257671.patch.1d319ed00f28@nixpkgs.nixlore.dev>
References: <257671@nixpkgs.nixlore.dev> <257671.patch.1d319ed00f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257671#discussion_r1340032203
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -1,44 +1,84 @@
> [...]
>  let
>    # For systemd features used by mkosi, see
>    # https://github.com/systemd/mkosi/blob/19bb5e274d9a9c23891905c4bcbb8f68955a701d/action.yaml#L64-L72
> -  systemdForMkosi = systemd.override {
> -    # Will be added in #243242
> -    # withRepart = true;
> -    # withBootloader = true;
> +  systemdForMkosi = (systemd.overrideAttrs (oldAttrs: rec {

Don't think `rec` is needed here
