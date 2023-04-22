From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sat, 22 Apr 2023 21:22:53 +0000
Message-ID: <216230.rc1174465484@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1174465484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,134 @@
> [...]
> +in
> +{
> +  options = {
> +    services.consul-template.instances = commonOptions { pkgName = "consul-template"; };
> +    services.vault-agent.instances = commonOptions { pkgName = "vault"; flavour = "vault-agent"; };
> +  };
> +
> +  config = mkMerge (map

I don't think we can safely assign config without easily creating infinite recursions
