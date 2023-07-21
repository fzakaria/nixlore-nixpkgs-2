From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 18:13:01 +0000
Message-ID: <244477.rc1270956151@nixpkgs.nixlore.dev>
In-Reply-To: <244477.patch.c3fc35cef7c2@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev> <244477.patch.c3fc35cef7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#discussion_r1270956151
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -566,6 +572,22 @@ let
>          example = "/var/src/secrets/example.org-route53-api-token";
>        };
>  
> +      credentialFiles = mkOption {

This option name is way too similarly named to credentialsFile. I think the description needs to clear up what the difference is first - that this allows you to securely pass any secret file paths which lego must read at runtime by adding them to Systemd's LoadCredential, which will in turn set the permissions appropriately within its mount namespace.
Maybe `secretFiles` would work, as then a user could correlate that with the lego documentation when figuring out how to configure the module.
