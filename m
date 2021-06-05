From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Sat, 05 Jun 2021 14:34:28 +0000
Message-ID: <125687.rc645997880@nixpkgs.nixlore.dev>
In-Reply-To: <125687.rc645913157@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.rc645913157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r645997880
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -0,0 +1,126 @@
> [...]
> +      description = "Lines added verbatim to the configuration file.";
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    users.users.soju = {

`useACMEHost` should work together with our `security.acme` module to provide ssl certificates for your module.

Take a look at [this](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/web-servers/pomerium.nix) as a rough guide.

If you want to implement this and need help just ping me.
