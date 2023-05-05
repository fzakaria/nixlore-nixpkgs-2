From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata module: add automatic claim
Date: Fri, 05 May 2023 15:23:20 +0000
Message-ID: <228479.rc1186225759@nixpkgs.nixlore.dev>
In-Reply-To: <228479.patch.db8b28dc5dcd@nixpkgs.nixlore.dev>
References: <228479@nixpkgs.nixlore.dev> <228479.patch.db8b28dc5dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228479#discussion_r1186225759
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -246,7 +255,25 @@ in {
>          PrivateTmp = true;
>          ProtectControlGroups = true;
>          PrivateMounts = true;
> -      };
> +      } // (lib.optionalAttrs (cfg.claim_token_file != null) {
> +        LoadCredential = [
> +          "netdata_claim_token:${cfg.claim_token_file}"

```suggestion
          "netdata_claim_token:${cfg.claimTokenFile}"
```
