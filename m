From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Mon, 10 May 2021 10:43:00 +0000
Message-ID: <120010.rc629255274@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc624972474@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc624972474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r629255274
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +  settings = format.generate "settings.toml" cfg.settings;
> +
> +  configFile = pkgs.writeText "config.toml" ''
> +    ${fileContents settings}
> +
> +    ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
> +  '';

Yes, but the toml documentation does in no way suffice for a new nix user. I can say this from experience; I just know how to do it because I wrote this module and I had to look into it - which is why I feel obligated to make the process easier for those using said module. Isn't that what this is ultimately supposed to do?
