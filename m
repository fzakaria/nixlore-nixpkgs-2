From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: harden and improve service
Date: Tue, 29 Sep 2020 00:47:14 +0000
Message-ID: <99039.rc496311950@nixpkgs.nixlore.dev>
In-Reply-To: <99039.patch.6e7e633a547a@nixpkgs.nixlore.dev>
References: <99039@nixpkgs.nixlore.dev> <99039.patch.6e7e633a547a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99039#discussion_r496311950
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -49,13 +49,54 @@ in
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "@chown"
> +          "~@resources"
> +          "@privileged"
> +        ];
> +        restartTriggers = [

`restartTriggers` not needed here because `cfg.configFile` is already contained in the `.service` file. The main (only?) thing `restartTriggers` does is add text to the `.service` file for the sake of having text that changes when the configuration changes. If the `.service` file has text that changes then `nixos-rebuild` knows to restart it.

Unfortunately this script is written in `perl` and not well understood as a result. @flokli and I have discussed how the situation can be improved on a few occasions already, I guess we just need to find the time to do something about it.
