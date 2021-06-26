From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 20:17:54 +0000
Message-ID: <126531.rc659219517@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651369829@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651369829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659219517
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +        "~* ^/(api|dav|\.well-known)/" = {
> +          proxyPass = "http://localhost:3456";
> +          extraConfig = ''
> +            client_max_body_size 20M;
> +          '';
> +        };
> +      };
> +    };

I think a little documentation would go a long way. The `nextcloud` module has an entire section in the manual. Maybe just a few lines that inform the sysadmin they are responsible for configuring `nginx` and a practical example of what most users should do
