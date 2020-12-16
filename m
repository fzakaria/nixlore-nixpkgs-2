From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Wed, 16 Dec 2020 21:43:12 +0000
Message-ID: <107057.rc544643897@nixpkgs.nixlore.dev>
In-Reply-To: <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r544643897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pandoc
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  buildFlags = [ "nvimpager.configured" ];
> +  preBuild = ''
> +    substituteInPlace nvimpager \
> +      --replace '/usr/bin/env bash' '${pkgs.bash}/bin/bash' \

This should be done by either invoking `patchShebangs` or by setting `/usr/bin/env bash` to `${pkgs.runtimeShell}`.
