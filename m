From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amd.sev: init
Date: Mon, 25 Jul 2022 18:24:54 +0000
Message-ID: <181079.rc929175332@nixpkgs.nixlore.dev>
In-Reply-To: <181079.patch.191f777c4af4@nixpkgs.nixlore.dev>
References: <181079@nixpkgs.nixlore.dev> <181079.patch.191f777c4af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181079#discussion_r929175332
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
> @@ -0,0 +1,51 @@
> +{ config, lib, ... }:
> +with lib;
> +let
> +  cfg = config.hardware.cpu.amd.sev;
> +  defaultGroup = "sev";

I think it's customary to allocate the group via `modules/misc/ids.nix` if you don't expect it to be dynamic. I guess you don't as the only way to use it is to add real users to that group.

I noticed other use `kvm` group for that: https://github.com/AMDESE/AMDSEV#prepare-host-os-3. Any reason to use a new group?
