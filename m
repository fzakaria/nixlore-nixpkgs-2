From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Fri, 07 Jan 2022 15:08:58 +0000
Message-ID: <153799.rc780324641@nixpkgs.nixlore.dev>
In-Reply-To: <153799.rc780281976@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev> <153799.rc780281976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#discussion_r780324641
X-GitHub-Login: ckiee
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

Oh, I just stole them from the `dnscrypt-proxy2` module: systemd seems to be happy and it still runs.
