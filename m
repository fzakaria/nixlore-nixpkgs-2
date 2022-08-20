From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Sat, 20 Aug 2022 12:36:04 +0000
Message-ID: <179034.rc950690959@nixpkgs.nixlore.dev>
In-Reply-To: <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r950690959
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +    sslCert = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Path to TLS certificate";
> +      apply = v: optionalString (v != null) "--ssl-cert=${v}";
> +    };
> +    key = mkOption {

Is this a secret?
