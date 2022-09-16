From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Fri, 16 Sep 2022 10:12:46 +0000
Message-ID: <144455.rc972869605@nixpkgs.nixlore.dev>
In-Reply-To: <144455.rc780880878@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.rc780880878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r972869605
X-GitHub-Login: alexprivalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    environment.systemPackages = [ pkgs.twingate ]; # for the CLI
> +    systemd.packages = [ pkgs.twingate ];
> +
> +    system.activationScripts.twingate = stringAfter ["etc"] ''
> +      mkdir -p '/etc/twingate'
> +
> +      cp -r -n ${pkgs.twingate}/etc/twingate/. /etc/twingate/

@aanderse , It seems that I mixed up something earlier. I've checked one more time and confirm that your suggestion is ok, applied.
