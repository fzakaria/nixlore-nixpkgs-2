From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Sun, 26 Jun 2022 20:09:25 +0000
Message-ID: <179155.rc906865306@nixpkgs.nixlore.dev>
In-Reply-To: <179155.patch.f7baa65db75b@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev> <179155.patch.f7baa65db75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#discussion_r906865306
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -308,7 +308,6 @@ in
>          StateDirectory = mkIf (cfg.dataDir == "/var/lib/caddy") [ "caddy" ];
>          LogsDirectory = mkIf (cfg.logDir == "/var/log/caddy") [ "caddy" ];
>          Restart = "on-abnormal";
> -        SupplementaryGroups = mkIf (length acmeVHosts != 0) [ "acme" ];

Removing this would be a pretty significantly breaking change, but it can also be argued this code was too naive to begin with.

With other web servers, [a default group is set](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L689) which would ensure that certificates would be accessible by the service if minimally configured.

For all other configurations, we assume that the user will use either SupplementaryGroups or extra groups for the web server's user (cfg.user) to grant access to the certificates. This way, users are aware of when the acme group is being shared across services as they have to do so explicitly. 

I agree that we shouldn't be automatically expanding the permissions scope of a service like this, but just to close the loop I'd like to point out this code originally should have iterated the acmeVHosts and build a list of SupplementaryGroups from that, rather than hard-coding "acme" as the one and only to add. What if the user made their own group like "acme-webservers" for example. Does that make sense?
