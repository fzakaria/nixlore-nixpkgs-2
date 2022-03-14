From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 22:54:27 +0000
Message-ID: <162063.rc826444018@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc826440102@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc826440102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826444018
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -172,7 +387,16 @@ in
>        serviceConfig = {
>          Restart = "no";
>          User = "root";
> -        ExecStart = "${pkgs.logrotate}/sbin/logrotate ${configFile}";
> +        ExecStart = "${pkgs.logrotate}/sbin/logrotate ${mailOption} ${cfg.configFile}";
> +      };
> +    };
> +    systemd.services.logrotate-checkconf = {

I don't understand services that explicitly check their config in prestart. Start itself will do that very same check just fine, I don't see the point of moving this to preStart (well, some services could start in degraded mode with minor errors, but if so for something like logrotate I'd say we want what can be rotated rotated? That's why I didn't add a dependency on this even if this from the main service)

The reason I made this service was that I wanted a warning on configuration switch when the configuration is bad -- because logrotate.service itself was disabled in #161929 as it broke testSwitch, so we've lost this feature recently. I find it more useful to get an immediate feedback in "the following services failed to start" block of config activation than waiting 1h for the next logrotate run and notice it didn't work later (who knows when) 


If you think that's overdoing it we can just remove this extra service, though. Or maybe figure a way to re-enable the main service without making testSwitch fail...
