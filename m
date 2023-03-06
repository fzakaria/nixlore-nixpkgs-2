From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Mon, 06 Mar 2023 14:36:23 +0000
Message-ID: <217482.rc1126508357@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126493716@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126493716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1126508357
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -489,6 +493,8 @@ in {
>          SystemCallFilter = ["@system-service" "~@privileged" "@chown"];
>          SystemCallArchitectures = "native";
>          RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
> +      } // lib.optionalAttrs (cfg.settings.oidc.client_secret_file != null) {
> +        LoadCredential = "hs_client_oidc_secret:${cfg.settings.oidc.client_secret_file}";

systemd can only see files or, as of writing, encrypted files. The encryption key may be in a TPM2 device or on disk. See more in https://systemd.io/CREDENTIALS/#encryption

AFAIK systemd does not provide support for other secrets managers.
