From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Sun, 10 Dec 2023 20:52:22 +0000
Message-ID: <212430.rc1421814576@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1421814576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -93,6 +93,22 @@ in {
>      (mkRemovedOptionModule [ "services" "nextcloud" "disableImagemagick" ] ''
>        Use services.nextcloud.enableImagemagick instead.
>      '')
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "config" "logLevel" ] [ "services" "nextcloud" "extraOptions" "loglevel" ])
> +    (mkRenamedOptionModule
> +      [ "services" "nextcloud" "config" "logType" ] [ "services" "nextcloud" "extraOptions" "log_type" ])

```suggestion
      [ "services" "nextcloud" "logLevel" ] [ "services" "nextcloud" "extraOptions" "loglevel" ])
    (mkRenamedOptionModule
      [ "services" "nextcloud" "logType" ] [ "services" "nextcloud" "extraOptions" "log_type" ])
```
those are not under config
