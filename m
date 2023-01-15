From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Sun, 15 Jan 2023 01:47:07 +0000
Message-ID: <171855.rc1070475687@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1070475687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -757,9 +791,11 @@ in
> [...]
> -        httpDiscoItems = if (cfg.uploadHttp != null)
> -            then [{ url = cfg.uploadHttp.domain; description = "HTTP upload endpoint";}]
> -            else [];
> +        httpDiscoItems =
> +          optional (cfg.uploadHttp != null)
> +            { url = cfg.uploadHttp.domain; description = "HTTP upload endpoint";} ++
> +          optional (cfg.httpFileShare != null)
> +            { url = cfg.httpFileShare.domain; description = "HTTP file share endpoint";};

```suggestion
        httpDiscoItems = optional (cfg.uploadHttp != null) {
          url = cfg.uploadHttp.domain; description = "HTTP upload endpoint";
        } ++ optional (cfg.httpFileShare != null) {
          url = cfg.httpFileShare.domain; description = "HTTP file share endpoint";
        };
```
