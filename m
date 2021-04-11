From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option rejectSSL exposing ssl_reject_handshake
Date: Sun, 11 Apr 2021 21:02:12 +0000
Message-ID: <119186.rc611245608@nixpkgs.nixlore.dev>
In-Reply-To: <119186.patch.821ca7d4cc96@nixpkgs.nixlore.dev>
References: <119186@nixpkgs.nixlore.dev> <119186.patch.821ca7d4cc96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119186#discussion_r611245608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -745,20 +748,28 @@ in
> [...]
> +          services.nginx.virtualHosts.<name>.forceSSL and
> +          services.nginx.virtualHosts.<name>.rejectSSL are mutually exclusive.
> +        '';
> +      }
> +
> +      {
> +        assertion = any (host: host.rejectSSL) (attrValues virtualHosts)
> +                    -> versionAtLeast cfg.package.version "1.19.4";

```suggestion
        assertion = any (host: host.rejectSSL) (attrValues virtualHosts) -> versionAtLeast cfg.package.version "1.19.4";
```
