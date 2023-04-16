From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sun, 16 Apr 2023 12:43:11 +0000
Message-ID: <225274.rc1167896405@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161951357@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161951357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1167896405
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +      path = cfg.extraPackages;
> +      environment = cfg.environment // compatEnv // options;
> +
> +      script = ''
> +        ${lib.concatLines (lib.mapAttrsToList (name: _: ''
> +          read -r ${name} <"$CREDENTIALS_DIRECTORY"/${name}
> +          export ${name}
> +        '') secrets)}

Did as I’ve said in the last comment.
