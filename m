From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:33:56 +0000
Message-ID: <201562.rc1028492035@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028472339@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028472339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028492035
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +      type = types.attrsOf types.str;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc = {
> +      "osquery/osquery.conf".text = toJSON cfg.config;
> +      "osquery/osquery.flags".text = concatStringsSep "\n" (mapAttrsToList (name: value: "--${name}=${value}") cfg.flags);

> Or perhaps we just remove the flagfile option when we put both of these in the Nix store.

Yeah, that's what I was getting at when I was interrogating whether we should have `flagfile` at all.
