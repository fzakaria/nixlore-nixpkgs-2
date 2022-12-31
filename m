From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sat, 31 Dec 2022 12:47:05 +0000
Message-ID: <207567.rc1059639538@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1057806170@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1057806170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1059639538
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,152 @@
> [...]
> +        RuntimeDirectory = "photoprism";
> +
> +        LoadCredential = lib.optionalString (cfg.passwordFile != null)
> +          "PHOTOPRISM_ADMIN_PASSWORD:${cfg.passwordFile}";
> +
> +        BindReadOnlyPaths = [
> +          "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"
> +          builtins.storeDir

I copied it from the paperless module. Did not think about it. I can remove it as well...
