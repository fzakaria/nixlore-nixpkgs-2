From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add prependConfig option
Date: Tue, 21 Mar 2023 21:28:54 +0000
Message-ID: <216829.rc1144007931@nixpkgs.nixlore.dev>
In-Reply-To: <216829.patch.5b64bfdfb5eb@nixpkgs.nixlore.dev>
References: <216829@nixpkgs.nixlore.dev> <216829.patch.5b64bfdfb5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216829#discussion_r1144007931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -594,6 +595,19 @@ in
> [...]
> +        default = "";
> +        description = lib.mdDoc ''
> +          Configuration lines prepended to the generated Nginx configuration
> +          file. Allows insertion of configuration that must appear before
> +          other directives.
> +        '';
> +        example = ''
> +          load_module /path/to/dynamic/module.so

If the only use case we can come up with is load_module then we should make this option specific to that to avoid confusion
