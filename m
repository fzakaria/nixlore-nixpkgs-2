From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 15:02:22 +0000
Message-ID: <110822.rc564579550@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564579550
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.step-ca = {
> +      wantedBy = [ "multi-user.target" ]; # todo fixme this should be like acme
> +      after = [ "network.target" ];
> +      path = [ pkgs.coreutils pkgs.step-ca pkgs.step-cli ];

I believe you can safely remove `coreutils` from `path` if it's only being used for `ExecReload`. Since the full path is being passed to `ExecReload`, it doesn't need to look at `PATH` to find the command.
