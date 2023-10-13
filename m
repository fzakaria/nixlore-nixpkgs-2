From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 13 Oct 2023 10:18:52 +0000
Message-ID: <171855.rc1358073979@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1358073979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -841,14 +877,18 @@ in
> [...]
>          Component ${toLua cfg.uploadHttp.domain} "http_upload"
>              http_upload_file_size_limit = ${cfg.uploadHttp.uploadFileSizeLimit}
>              http_upload_expire_after = ${cfg.uploadHttp.uploadExpireAfter}
>              ${lib.optionalString (cfg.uploadHttp.userQuota != null) "http_upload_quota = ${toLua cfg.uploadHttp.userQuota}"}
>              http_upload_path = ${toLua cfg.uploadHttp.httpUploadPath}
>        ''}
>  
> +      ${ lib.optionalString (cfg.httpFileShare != null) ''

```suggestion
      ${lib.optionalString (cfg.httpFileShare != null) ''
```
