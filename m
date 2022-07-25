From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 11:25:04 +0000
Message-ID: <182756.rc928772536@nixpkgs.nixlore.dev>
In-Reply-To: <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r928772536
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -0,0 +1,173 @@
> [...]
> +        SupplementaryGroups = with config.users.groups; [
> +          input.name
> +          uinput.name
> +        ];
> +      };
> +      script = ''
> +        ${cfg.package}/bin/kanata \
> +          --cfg ${mkConfig keyboard}

this is simple enough to be done in `ExecStart`, without having to fork a shell for each service
