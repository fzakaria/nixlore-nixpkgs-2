From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Mon, 04 Jan 2021 21:01:31 +0000
Message-ID: <108402.rc551566533@nixpkgs.nixlore.dev>
In-Reply-To: <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r551566533
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appgate-sdp.nix b/nixos/modules/programs/appgate-sdp.nix
> @@ -0,0 +1,84 @@
> [...]
> +          Restart = "always";
> +          Type = "forking";
> +          ExecStartPre = ''
> +            /bin/sh -c "test -e /etc/resolv.appgate && (${pkgs.e2fsprogs}/bin/chattr -i /etc/resolv.conf || :; ${pkgs.coreutils}/bin/mv /etc/resolv.appgate /etc/resolv.conf) ||:"
> +          '';
> +          ExecStart = "${pkgs.appgate-sdp}/opt/appgate/appgate-driver";
> +          PrivateTmp = true;
> +          Environment = "PATH=$PATH:${makeBinPath [ pkgs.iproute pkgs.networkmanager pkgs.dnsmasq ]}";

Maybe you want to use `paths` instead?
