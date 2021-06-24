From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: generate TOML config via formats
Date: Thu, 24 Jun 2021 22:27:22 +0000
Message-ID: <126247.rc658325823@nixpkgs.nixlore.dev>
In-Reply-To: <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
References: <126247@nixpkgs.nixlore.dev> <126247.patch.3f0fb7610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126247#discussion_r658325823
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -23,6 +33,13 @@ in
> [...]
>    config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.config == "" || cfg.settings == {};
> +        message = "Using the stringly typed .config attribute is discouraged. Use the TOML typed .settings attribute instead.";
> +      }
> +    ];
> +

Should the error message not be something like "at most one of the .config attribute and the .settings attribute may be set"?
