From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: fix config validation with hostnames in proxy_pass
Date: Sun, 25 Dec 2022 20:16:11 +0000
Message-ID: <207413.rc1056994110@nixpkgs.nixlore.dev>
In-Reply-To: <207413.patch.826c415ec8b0@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev> <207413.patch.826c415ec8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413#discussion_r1056994110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -402,24 +402,63 @@ let
> [...]
> +        break
> +      fi
> +      sleep 1
> +    done
> +    nginx -t -c /etc/nginx.conf || true
> +  '';
> +
> +  validatedConfigFile = pkgs.runCommand "validated-nginx.conf" { nativeBuildInputs = [ cfg.package pkgs.bubblewrap pkgs.fakedns pkgs.getent ]; } ''

```suggestion
  validatedConfigFile = pkgs.runCommand "validated-nginx.conf" {
    nativeBuildInputs = with pkgs; [ cfg.package bubblewrap fakedns getent ];
  } ''
```
