From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add clash-verge out-box tun support
Date: Mon, 27 Mar 2023 04:55:05 +0000
Message-ID: <223287.rc1148784484@nixpkgs.nixlore.dev>
In-Reply-To: <223287.rc1148684529@nixpkgs.nixlore.dev>
References: <223287@nixpkgs.nixlore.dev> <223287.rc1148684529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223287#discussion_r1148784484
X-GitHub-Login: yswtrue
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

Because `clash-verge` use the relative path to run clash core instead of using $PATH environment, I have to link to wrapped clash core back to the `bin/` folder to make `clash-verge` use warped clash core
