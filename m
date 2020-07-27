From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Mon, 27 Jul 2020 20:59:44 +0000
Message-ID: <94022.rc461166542@nixpkgs.nixlore.dev>
In-Reply-To: <94022.patch.87be60db4047@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev> <94022.patch.87be60db4047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#discussion_r461166542
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -376,20 +376,10 @@ in
> [...]
>        default = "nixos";
> -      # Only allow hostnames without the domain name part (i.e. no FQDNs, see
> -      # e.g. "man 5 hostname") and require valid DNS labels (recommended
> -      # syntax). Note: We also allow underscores for compatibility/legacy
> -      # reasons (as undocumented feature):
> -      type = types.strMatching
> -        "^$|^[[:alpha:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$";
> +      type = types.str;

I think it would be best if we'd still limit the maximum length to 63 characters as that is actually a strict limit.
