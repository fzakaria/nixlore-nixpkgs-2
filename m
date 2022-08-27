From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 27 Aug 2022 11:40:42 +0000
Message-ID: <187147.rc956572865@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc956294239@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc956294239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r956572865
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,71 @@
> [...]
> +        ProtectHome = "yes";
> +        ExecStart = ''
> +          ${pkgs.languagetool}/bin/languagetool-http-server \
> +          --port ${toString cfg.port} \
> +          ${optionalString cfg.public "--public"} \
> +          ${optionalString (! isNull cfg.allowOrigin) "--allow-origin ${cfg.allowOrigin}"} \
> +          "--configuration" ${settingsFormat.generate "languagetool.conf" cfg.settings}
> +          '';

Agreed.
