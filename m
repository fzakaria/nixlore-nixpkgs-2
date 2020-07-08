From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 22:36:04 +0000
Message-ID: <92468.rc451862508@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc451790628@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc451790628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451862508
X-GitHub-Login: ghost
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

Not sure. The user would have to make quite a lot of changes to make it work with certificate verification, because the videobridge connects to localhost I think. If the user is able to change all that, they can just as well use mkForce here to change the option. One could say that it is better this way because the user is warned that this option really shouldn't be changed, because it will most probably break the service.
So I have a slight preference for leaving it as it is.
But I'm looking into the possibility of using a proper domain name and certificate to connect to the server, making i unnecessary to set the option here.
