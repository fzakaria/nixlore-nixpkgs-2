From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Tue, 23 Nov 2021 00:10:04 +0000
Message-ID: <146751.rc754725004@nixpkgs.nixlore.dev>
In-Reply-To: <146751.patch.67df18184c95@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.patch.67df18184c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r754725004
X-GitHub-Login: aanderse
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

Not important and definitely preference... but how do you feel about `ConfigurationDirectory = "asusd";` instead?
