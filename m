From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bird: drop bird1 package & modules; hardening
Date: Tue, 22 Feb 2022 21:04:43 +0000
Message-ID: <161193.rc812356192@nixpkgs.nixlore.dev>
In-Reply-To: <161193.rc811444804@nixpkgs.nixlore.dev>
References: <161193@nixpkgs.nixlore.dev> <161193.rc811444804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161193#discussion_r812356192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -3,103 +3,103 @@
> [...]
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf -u bird2 -g bird2";
> +        ExecReload = "/bin/sh -c '${pkgs.bird}/bin/bird -c /etc/bird/bird2.conf -p && ${pkgs.bird}/bin/birdc configure'";
> +        ExecStop = "${pkgs.bird}/bin/birdc down";
> +        CapabilityBoundingSet = [
> +          "CAP_CHOWN"
> +          "CAP_FOWNER"
> +          "CAP_DAC_OVERRIDE"

CAP_CHOWN and CAP_FOWNER are used to set permissions on the control socket. The test runs fine without CAP_DAC_OVERRIDE, so not sure why it would be required.
