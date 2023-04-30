From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sun, 30 Apr 2023 16:48:02 +0000
Message-ID: <216230.rc1181261211@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1181261211
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,128 @@
> [...]
> +    services.consul-template.instances = commonOptions { pkgName = "consul-template"; };
> +    services.vault-agent.instances = commonOptions { pkgName = "vault"; flavour = "vault-agent"; };
> +  };
> +
> +  config = mkMerge (map
> +    (flavour:
> +      let cfg = config.services.${flavour}; in
> +      mkIf (cfg.instances != { }) {

To make this a little bit easier to follow you could remove the `mkIf` check here. `mapAttrs` wouldn't have anything to map over and would return `{}`, so then nothing would be merged into `systemd.services`.
