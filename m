From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sat, 22 Apr 2023 21:45:10 +0000
Message-ID: <216230.rc1174467630@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1174465484@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1174465484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1174467630
X-GitHub-Login: emilylange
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

Can you elaborate please?
I genuinely have no idea what you could mean by that.

In case, as a blind guess, it's the `mkMerge` you are referring to:
We chose it because 62 different modules use it similarly:

regex query: `/^\s*config = mkMerge/`
github search: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F%5E%5Cs*config+%3D+mkMerge%2F&type=code

and we wanted to deduplicate that section of code
