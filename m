From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Wed, 05 Jul 2023 03:12:43 +0000
Message-ID: <241562.rc1252491134@nixpkgs.nixlore.dev>
In-Reply-To: <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1252491134
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -41,6 +41,30 @@ in
> [...]
> +
> +    pictrs-api-key = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = lib.mdDoc "File which contains the value of `pictrs.api_key`, will be read at runtime.";
> +    };
> +
> +    email-password = mkOption {

More consistent
```suggestion
    smtpPasswordFile = mkOption {
```
