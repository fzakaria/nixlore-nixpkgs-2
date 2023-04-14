From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Fri, 14 Apr 2023 16:21:37 +0000
Message-ID: <220761.rc1167043942@nixpkgs.nixlore.dev>
In-Reply-To: <220761.rc1164760894@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.rc1164760894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1167043942
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/picosnitch.nix b/nixos/modules/services/networking/picosnitch.nix
> @@ -0,0 +1,26 @@
> [...]
> +      description = "picosnitch";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        RestartSec = 5;
> +        ExecStart = "${pkgs.picosnitch}/bin/picosnitch start-no-daemon";
> +        PIDFile = "/run/picosnitch.pid";

I already made that change https://github.com/NixOS/nixpkgs/pull/220761/commits/2e60a7dc5c33a0019d5c3398e9a673a56871683b
