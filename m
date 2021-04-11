From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option rejectSSL exposing ssl_reject_handshake
Date: Sun, 11 Apr 2021 21:03:08 +0000
Message-ID: <119186.rc611245696@nixpkgs.nixlore.dev>
In-Reply-To: <119186.patch.821ca7d4cc96@nixpkgs.nixlore.dev>
References: <119186@nixpkgs.nixlore.dev> <119186.patch.821ca7d4cc96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119186#discussion_r611245696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -230,13 +230,13 @@ let
>  
>          defaultListen =
>            if vhost.listen != [] then vhost.listen
> -          else ((optionals hasSSL (
> -            singleton                    { addr = "0.0.0.0"; port = 443; ssl = true; }
> +          else optionals (hasSSL || vhost.rejectSSL) (
> +            singleton              { addr = "0.0.0.0"; port = 443; ssl = true; }

```suggestion
            singleton { addr = "0.0.0.0"; port = 443; ssl = true; }
```
