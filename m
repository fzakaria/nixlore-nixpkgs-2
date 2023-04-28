From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 28 Apr 2023 05:46:47 +0000
Message-ID: <220616.rc1179952158@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176604751@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176604751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1179952158
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,50 @@
> [...]
> +        serviceConfig = {
> +          ExecStart = "${pkgs.nordvpn}/bin/nordvpnd";
> +          NonBlocking = true;
> +          KillMode = "process";
> +          Restart = "on-failure";
> +          RestartSec = 5;
> +          RuntimeDirectory = "nordvpn";
> +          RuntimeDirectoryMode = "0750";

hmm, you're right. Both the service and `tmpfiles` rule are taken directly from the files on the original .deb package. I'll remove the rule since it appears everything runs fine without it.
