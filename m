From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add clash-verge out-box tun support
Date: Mon, 27 Mar 2023 00:33:16 +0000
Message-ID: <223287.rc1148684529@nixpkgs.nixlore.dev>
In-Reply-To: <223287.patch.2cd2eb55b651@nixpkgs.nixlore.dev>
References: <223287@nixpkgs.nixlore.dev> <223287.patch.2cd2eb55b651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223287#discussion_r1148684529
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -0,0 +1,44 @@
> [...]
> +      mv usr $out
> +      mv $out/bin/clash-meta $out/bin/clash-meta-origin
> +      mv $out/bin/clash $out/bin/clash-origin
> +      ln -s /run/wrappers/bin/clash-meta $out/bin/clash-meta
> +      ln -s /run/wrappers/bin/clash $out/bin/clash
> +      runHook postInstall
> +    '';
> +  });

Don't do this, `/run/wrappers/bin` is ordered before `/run/current-system/sw/bin` in PATH, thus the wrapper automatically takes precedence.
