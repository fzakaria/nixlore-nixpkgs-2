From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:39:49 +0000
Message-ID: <260902.rc1376242153@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376242153
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  options = {
> +    services.preload = { enable = mkEnableOption (mdDoc "preload"); };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.preload = {
> +      description = "preload daemon";

This description doesn't say anything new. While this should be quite a short description (no more than one sentence, preferably less than 12 words or something), would you mind using this to describe the intent/purpose of the daemon?
