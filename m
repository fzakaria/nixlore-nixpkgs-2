From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] rc-9front: init at 2022-11-01
Date: Sun, 06 Aug 2023 22:08:43 +0000
Message-ID: <246811.rc1285267787@nixpkgs.nixlore.dev>
In-Reply-To: <246811.patch.b8e8938594c0@nixpkgs.nixlore.dev>
References: <246811@nixpkgs.nixlore.dev> <246811.patch.b8e8938594c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246811#discussion_r1285267787
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ byacc installShellFiles ];
> +  enableParallelBuilding = true;
> +  patches = [ ./path.patch ];
> +
> +  buildPhase = ''
> +    make PREFIX=$out

Hum, it should be not needed. A simple `makeFlags = [prefix=out]` should suffice.
