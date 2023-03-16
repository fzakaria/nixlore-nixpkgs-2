From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Thu, 16 Mar 2023 20:43:04 +0000
Message-ID: <221075.rc1139339169@nixpkgs.nixlore.dev>
In-Reply-To: <221075.rc1139319604@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.rc1139319604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1139339169
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,67 @@
> [...]
> +        if lib.isPath cfg.extraCss
> +        then {source = cfg.extraCss;}
> +        else {text = cfg.extraCss;};
> +
> +      "greetd/regreet.toml" =
> +        if lib.isPath cfg.settings
> +        then settingsFormat.generate "regreet.toml" cfg.settings
> +        else cfg.settings;

Should have also been `"regreet.toml".source`. Fixed that as well.
