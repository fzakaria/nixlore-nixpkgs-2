From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 20:34:09 +0000
Message-ID: <165883.rc835958989@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835942187@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835942187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835958989
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,138 @@
> [...]
> +        example = "example-user";
> +        type = types.nullOr types.str;
> +      };
> +
> +      # Note: It does not make sense to provide a way to declaratively
> +      # set an authentication cookie, because they have to be requested
> +      # for every new connection and would only work once.
> +      password = mkOption {

Doesn't the warning in the description and the `passwordFile` option right below exactly implement the proposal from the issue you linked? As far as I understand, the goal is not to eliminate all options that store secrets in the Nix store (as there might be use cases where this is not a problem), but rather to provide a way to avoid doing that.
