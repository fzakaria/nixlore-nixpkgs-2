From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 19:55:54 +0000
Message-ID: <92468.rc451790628@nixpkgs.nixlore.dev>
In-Reply-To: <92468.patch.5ff05249cfbc@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.patch.5ff05249cfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451790628
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,339 @@
> [...]
> +    services.jitsi-videobridge = mkIf cfg.videobridge.enable {
> +      enable = true;
> +      xmppConfigs."localhost" = {
> +        userName = "jvb";
> +        domain = "auth.${cfg.hostName}";
> +        passwordFile = "/var/lib/jitsi-meet/videobridge-secret";
> +        mucJids = "jvbbrewery@internal.${cfg.hostName}";
> +        disableCertificateVerification = true;

Shouldn't we use `mkDefault` for declarations like this?
