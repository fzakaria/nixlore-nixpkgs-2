From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pantalaimon: add pantalaimon service
Date: Sat, 29 May 2021 18:09:13 +0000
Message-ID: <124882.rc641967869@nixpkgs.nixlore.dev>
In-Reply-To: <124882.patch.52719497fd2e@nixpkgs.nixlore.dev>
References: <124882@nixpkgs.nixlore.dev> <124882.patch.52719497fd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124882#discussion_r641967869
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/pantalaimon.nix b/nixos/modules/services/matrix/pantalaimon.nix
> @@ -0,0 +1,70 @@
> [...]
> +    systemd.services.pantalaimon = {
> +      description = "Pantalaimon E2E Matrix reverse proxy";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {

Can we run this without `root` privileges?
