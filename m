From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Mon, 06 Mar 2023 14:37:54 +0000
Message-ID: <217482.rc1126510606@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126494973@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126494973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1126510606
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -11,7 +11,14 @@ with lib; let
> [...]
>    settingsFormat = pkgs.formats.yaml {};
> -  configFile = settingsFormat.generate "headscale.yaml" cfg.settings;
> +  settingsRewritten = cfg.settings // lib.optionalAttrs (cfg.settings.oidc.client_secret_file != null) {
> +    # Overriding the path to the secret file, because headscale should see the
> +    # where systemd places its secret, not the original path. This allows the
> +    # secret to be readable only by root, and systemd managing its access. The
> +    # secret is loaded by systemd's LoadCredential.
> +    oidc.client_secret_file = "\${CREDENTIALS_DIRECTORY}/hs_client_oidc_secret";

Yes. The original idea was to:
- the original credential path goes to systemd.
- the "derived" credential path goes to headscale.

I now think there is a better way, commented above in https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1126503743 .
