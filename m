From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 10 Jul 2022 20:28:18 +0000
Message-ID: <181013.rc917443012@nixpkgs.nixlore.dev>
In-Reply-To: <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r917443012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,180 @@
> [...]
> +    };
> +
> +    assertions = [
> +      {
> +        assertion = cfg.selfSignedCert.enable ->
> +          (cfg.selfSignedCert.organization != null) &&
> +            (cfg.selfSignedCert.hostname != null);
> +        message = "You must specify Organization and CN when using a self-signed certificate.";

Do these even matter? We could probably default them to nixos-user or something.
