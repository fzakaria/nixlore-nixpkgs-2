From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Fri, 07 Jan 2022 14:04:01 +0000
Message-ID: <153799.rc780281976@nixpkgs.nixlore.dev>
In-Reply-To: <153799.patch.5f361eda7874@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev> <153799.patch.5f361eda7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#discussion_r780281976
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguard-dnsproxy.nix b/nixos/modules/services/networking/adguard-dnsproxy.nix
> @@ -0,0 +1,98 @@
> [...]
> +      ++ optional cfg.verbose "--verbose";
> +
> +    systemd.services.adguard-dnsproxy = {
> +      description = "adguard-dnsproxy";
> +      wants = [ "network-online.target" "nss-lookup.target" ];
> +      before = [ "nss-lookup.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

Where do these hardening options come from? Upstream documentation? Experimentation?
