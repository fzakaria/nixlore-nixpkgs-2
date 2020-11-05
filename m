From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 05 Nov 2020 11:07:53 +0000
Message-ID: <89572.rc517969200@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc491344584@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc491344584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r517969200
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +71,110 @@ in
> [...]
> +      server = {
> +        directory = mkDefault cfg.stateDir;
> +        username = cfg.user;
> +        chroot = cfg.stateDir;
> +        pidfile = ''""'';
> +        interface = mkDefault ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));
> +        access-control = mkDefault ([ "127.0.0.0/8 allow" ] ++ (optional config.networking.enableIPv6 "::1/128 allow"));
> +        auto-trust-anchor-file = mkIf cfg.enableRootTrustAnchor rootTrustAnchorFile;

I don't know of other modules but I'd advise to use `security.pki.certificateFiles`. This option contains `cacert` by default but also allows users to blacklist untrusted CA or add custom certificates.
