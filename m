From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 07 Aug 2021 03:53:25 +0000
Message-ID: <130380.rc684578969@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.49988059476e@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.49988059476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r684578969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
> @@ -172,6 +172,17 @@ in
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${pkgs.touchegg}/bin/touchegg --daemon";
> +          Restart = "on-failure";
> +        };
> +      };

Maybe add this as a separate module, I think this will be useful for applications like [touche](https://github.com/JoseExposito/touche).
