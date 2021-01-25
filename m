From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 25 Jan 2021 23:51:14 +0000
Message-ID: <109393.rc564120908@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564120908
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,114 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = [
> +          "" # this hides/overrides what's in the original entry
> +          "${cfg.package}/bin/bee --config=${configFile} start"
> +        ];
> +        # NOTE this would create the dir with the wrong permissions
> +        #StateDirectory = "${cfg.settings.data-dir}";

See comment above from other option.
