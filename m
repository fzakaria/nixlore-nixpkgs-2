From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:15:21 +0000
Message-ID: <124435.rc639269104@nixpkgs.nixlore.dev>
In-Reply-To: <124435.r668441885@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.r668441885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639269104
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/conduit.nix b/nixos/modules/services/misc/conduit.nix
> @@ -0,0 +1,118 @@
> [...]
> +        description = "Conduit Matrix Server";
> +        documentation = [ "https://gitlab.com/famedly/conduit/" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          DynamicUser = true;
> +          PrivateTmp = true;
> +          StateDirectory = "conduit";
> +          Environment="CONDUIT_CONFIG=${configFile}";

Please add the possibility to enhance the environment variables. One may want to set `RUST_BACKTRACE` or `ROCKET` configuration options.
