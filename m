From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 18:22:17 +0000
Message-ID: <118294.rc606359470@nixpkgs.nixlore.dev>
In-Reply-To: <118294.rc606115673@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.rc606115673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606359470
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      # Don't kill a user session when using nixos-rebuild
> +      restartIfChanged = false;
> +
> +      wantedBy = [ "graphical.target" ];
> +    };
> +
> +    systemd.defaultUnit = "graphical.target";

I don't think we should mess with an unknown user. The default_session.user might be a normal user when using greetd for autologin (in this case "repeated" autologin, e.g. in a kiosk-style deployment)
