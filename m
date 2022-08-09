From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amd.sev: init
Date: Tue, 09 Aug 2022 07:36:54 +0000
Message-ID: <181079.rc941003106@nixpkgs.nixlore.dev>
In-Reply-To: <181079.rc929175332@nixpkgs.nixlore.dev>
References: <181079@nixpkgs.nixlore.dev> <181079.rc929175332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181079#discussion_r941003106
X-GitHub-Login: rvolosatovs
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

For separation of concerns, one may not want to give access to the TEE (`/dev/sev`) to every user with access to `/dev/kvm`. In particular, for security reasons, but also due to hardware limits on simultaneously running enclaves.
See https://github.com/systemd/systemd/pull/15593 for more details.
