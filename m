From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 14:34:53 +0000
Message-ID: <210469.rc1069532486@nixpkgs.nixlore.dev>
In-Reply-To: <210469.rc1069304983@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.rc1069304983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069532486
X-GitHub-Login: pennae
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

adding something to `systemd.packages` does not add that thing to the `$PATH` of every service, it only imports systemd units and hooks defined by upstream. to add anything to the path of a service the `systemd.services.<name>.path` attribute has to be used. in this case neither seems to be necessary since the package doesn't include hooks or units, and the service (presumably) runs fine without the package in its path?
