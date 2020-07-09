From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Thu, 09 Jul 2020 15:26:13 +0000
Message-ID: <92468.rc452301986@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc451790628@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc451790628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r452301986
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

Fair enough then. I assumed that this was an opinionated default (that should be easily changeable), but apparently it isn't :)
