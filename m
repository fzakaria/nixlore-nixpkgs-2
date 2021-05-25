From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:11:35 +0000
Message-ID: <124435.rc639267723@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639267723
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +
> +    config = mkIf cfg.enable {
> +      services.conduit.settings = {
> +        database_path = "/var/lib/conduit/conduit.db";
> +        port = mkDefault 6167;
> +        max_request_size = mkDefault 20000000;
> +        allow_registration = mkDefault false;

These settings are optional, so is there a value for providing a downstream default? If you are diverging from the upstream defaults (I didn't check), please add a comment, why.
