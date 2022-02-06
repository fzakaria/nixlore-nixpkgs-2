From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: init module
Date: Sun, 06 Feb 2022 19:32:54 +0000
Message-ID: <158321.rc800223429@nixpkgs.nixlore.dev>
In-Reply-To: <158321.patch.4e6d5b46b270@nixpkgs.nixlore.dev>
References: <158321@nixpkgs.nixlore.dev> <158321.patch.4e6d5b46b270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158321#discussion_r800223429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/easyeffects.nix b/nixos/modules/services/desktops/pipewire/easyeffects.nix
> @@ -0,0 +1,45 @@
> [...]
> +        message = "Easyeffects requires Pipewire to be enabled and is not compatible with PulseAudio.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.user.services.easyeffects = {

I am not convinced this belongs to Nixpkgs. A module named after a program IMO implies some degree of officiality and even being the recommended way to install the software, but this service has nothing to do with upstream Pipewire.
