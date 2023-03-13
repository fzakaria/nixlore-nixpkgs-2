From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:21:37 +0000
Message-ID: <221075.rc1134675412@nixpkgs.nixlore.dev>
In-Reply-To: <221075.rc1134668598@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.rc1134668598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134675412
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    environment.etc = {
> +      "greetd/regreet.toml".source = settingsType.generate "regreet.toml" cfg.settings;
> +      "greetd/regreet.css".source = pkgs.writeText "regreet.css" cfg.extraCss;
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/log/regreet 0755 greeter greeter - -"

Indeed, I haven't thought of this. Good point.
