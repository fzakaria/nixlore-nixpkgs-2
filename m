From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Mon, 26 Dec 2022 10:23:48 +0000
Message-ID: <207108.rc1057179632@nixpkgs.nixlore.dev>
In-Reply-To: <207108.rc1056987870@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.rc1056987870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1057179632
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +          (builtins.map (o: ''
> +            [ -e "''$${o}" ] || ln -s ${nix.${o}} ''$${o}
> +          ''))
> +          (builtins.concatStringsSep "\n")
> +        ]
> +    }
> +  '';
> +  dontFixup = true;

I've added the rationale in a code comment.
