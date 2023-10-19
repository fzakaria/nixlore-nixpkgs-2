From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 13:59:50 +0000
Message-ID: <258558.rc1365597111@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1687781537@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1687781537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365597111
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.c2FmZQ-server = {
> +      description = "c2FmZQ is an application that can securely encrypt, store, and share files, including but not limited to pictures and videos.";
> +      documentation = [ "https://github.com/c2FmZQ/c2FmZQ" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "network-online.target" ];
> +
> +      serviceConfig = {

It seems that all the server configuration options can be configured with environment variables, which is neat for secret management with i.e. sops-nix.
Could you expose `cfg.environmentFiles` which accepts a list of paths? `serviceConfig.EnvironmentFile` seems to accept lists.
