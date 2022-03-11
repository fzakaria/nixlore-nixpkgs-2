From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguard-exporter: add service
Date: Fri, 11 Mar 2022 17:26:47 +0000
Message-ID: <163676.rc824924862@nixpkgs.nixlore.dev>
In-Reply-To: <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
References: <163676@nixpkgs.nixlore.dev> <163676.patch.44642f2568a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163676#discussion_r824924862
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    protocol = mkOption {
> +      type = types.str;
> +      default = "http";
> +      description = ''
> +        Protocol to use to query Adguard (i.e. the http scheme, either http or https)
> +      '';
> +    };

is this needed a lot? it feels sufficiently obscure to not require a nixos level option, especially since you've added an `extraArgs` list.

if this is used to allow local adguard install without requiring tls certs it might make sense to default to `http` only if `hostname` is `localhost`, otherwise to `https`.
