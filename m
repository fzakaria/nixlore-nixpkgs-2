From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:23:35 +0000
Message-ID: <162484.rc875964613@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r977050757@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r977050757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875964613
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,74 @@
> [...]
> +    exec ${bundleCfg.package}/bin/${bundleCfg.executable}
> +  '';
> +
> +in {
> +  # This is keter, which loads our app on deploy, and checks if it is healthy
> +  # be very careful putting anything in here that changes,
> +  # any change to the systemd unit can cause brief windows of downtime
> +  # because nixos has to restart the unit.

Why is this here? Users might not look at this file before using it.
