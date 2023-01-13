From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 13:49:38 +0000
Message-ID: <210469.rc1069482094@nixpkgs.nixlore.dev>
In-Reply-To: <210469.rc1069304983@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.rc1069304983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069482094
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,103 @@
> [...]
> +        multiple renderers on your network, you MUST set this.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      packages = [ pkgs.gmrender-resurrect ];

Good point about using `cfg.package`.  I'm afraid I don't understand your question about putting the package in the `path`, though?
