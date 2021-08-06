From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 06 Aug 2021 07:20:35 +0000
Message-ID: <132082.rc684005653@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc683990766@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc683990766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r684005653
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,107 @@
> [...]
> +        cfg.package
> +      ];
> +
> +      script = ''
> +        nordvpn disconnect
> +        nordvpn set technology ${cfg.connect.technology}
> +        nordvpn logout
> +        nordvpn login --username ${cfg.connect.username} --password "$(cat ${cfg.connect.passwordFile})"

Is there existing nixos module that utilize similar approach?
