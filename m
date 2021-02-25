From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 25 Feb 2021 14:59:09 +0000
Message-ID: <113244.rc582902470@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc582892822@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc582892822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r582902470
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,220 @@
> [...]
> +              proxy_pass http://${cfg.address}:${toString port};
> +              proxy_pass_request_body off;
> +              proxy_set_header Content-Length "";
> +              proxy_set_header X-Original-URI $request_uri;
> +          }
> +              location ~ ^/([^/]+)/([^/]+)/(HEAD|info/refs|objects/info/.*|git-upload-pack).*$ {
> +                  auth_request /authorize;
> +                  root /var/lib/git;

absolutely, thanks!
