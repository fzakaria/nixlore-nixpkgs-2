From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Wed, 17 Feb 2021 07:33:26 +0000
Message-ID: <113362.rc577382032@nixpkgs.nixlore.dev>
In-Reply-To: <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev> <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#discussion_r577382032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libtpms/default.nix b/pkgs/tools/security/libtpms/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "dev"
> +  ];
> +  patchPhase = ''
> +    patchShebangs bootstrap.sh
> +  '';
> +  preConfigure = ''
> +    ./bootstrap.sh
> +  '';

Perhaps this could be replaced with `autoreconfHook`.
