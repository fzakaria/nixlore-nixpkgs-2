From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sun, 31 Jan 2021 02:00:57 +0000
Message-ID: <109393.rc567351094@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567351094
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,119 @@
> [...]
> +      settings = mkOption {
> +        type = format.type;
> +        default = {
> +          # TODO these don't show up in cfg.settings
> +          data-dir             = "/var/lib/bee";
> +          password-file        = "/var/lib/bee/password";
> +          clef-signer-endpoint = "/var/lib/bee-clef/clef.ipc";
> +        };

You should set default values below, not here. Anything you put in a `default` block will be overwritten as soon as the user puts **any** value in. What you have below is all that is needed and is the correct way to do this.
