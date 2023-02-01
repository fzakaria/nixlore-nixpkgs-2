From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 01 Feb 2023 20:24:24 +0000
Message-ID: <175000.rc1093694574@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1093694574
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +  '';
> +
> +  configDir = cfg.dataDir + "/config";
> +
> +  opensearchYml = pkgs.writeTextFile {
> +    name = "opensearch.yml";
> +    text = opensearchConfig;
> +  };

Instead of build the config by hand, try `pkgs.formats.yaml` from RFC 42.

https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
