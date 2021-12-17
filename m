From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Fri, 17 Dec 2021 18:34:44 +0000
Message-ID: <147516.rc771611876@nixpkgs.nixlore.dev>
In-Reply-To: <147516.rc771578912@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev> <147516.rc771578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#discussion_r771611876
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -207,13 +207,19 @@ in
> [...]
>            };
>        };
>  
> +    users.users._dhcpcd = {
> +      isSystemUser = true;
> +      group = "_dhcpcd";
> +    };
> +    users.groups._dhcpcd = {};

applied here, looks all good :+1:
