From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Tue, 23 Nov 2021 12:55:24 +0000
Message-ID: <146751.rc755096054@nixpkgs.nixlore.dev>
In-Reply-To: <146751.rc754725004@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.rc754725004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r755096054
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/asusd.nix b/nixos/modules/services/misc/asusd.nix
> @@ -0,0 +1,77 @@
> [...]
> +    environment.etc."asusd/asusd-ledmodes.toml".source = tomlFormat.generate "asusd-ledmodes.toml" cfg.ledmodes;
> +
> +    systemd.services.asusd = {
> +      description = "Asus Control Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "dbus.socket" ];
> +      environment.IS_SERVICE = "1";
> +      preStart = ''

Good suggestion! I wasn't aware of `ConfigurationDirectory`. Seems better using that, even though `asusd` does not use the `CONFIGURATION_DIRECTORY` env var.
Thanks :+1:
