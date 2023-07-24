From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Mon, 24 Jul 2023 06:34:41 +0000
Message-ID: <244477.rc1271809040@nixpkgs.nixlore.dev>
In-Reply-To: <244477.rc1270956151@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev> <244477.rc1270956151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#discussion_r1271809040
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -566,6 +572,22 @@ let
>          example = "/var/src/secrets/example.org-route53-api-token";
>        };
>  
> +      credentialFiles = mkOption {

I agree that having both `credentialsFile` and `credentialFiles` is confusing. But I feel like the new option `credentialFiles` is correctly named as it describes the intent with the same terminology as lego. `secretFiles` is not bad but it misleads the intent for secret-only files while it can be used for any credentials. However, the existing option `credentialsFile` could be renamed `environmentFile` to better represent its intent. That would solve the confusion.
