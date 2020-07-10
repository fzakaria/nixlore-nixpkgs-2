From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: init at 3.3
Date: Fri, 10 Jul 2020 21:06:50 +0000
Message-ID: <92813.rc453077480@nixpkgs.nixlore.dev>
In-Reply-To: <92813.patch.f2902f88ec65@nixpkgs.nixlore.dev>
References: <92813@nixpkgs.nixlore.dev> <92813.patch.f2902f88ec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92813#discussion_r453077480
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  patches = [ ./sysstatedir.patch ];
> +
> +  preConfigure = "cd src";
> +
> +  cmakeFlags = [ "-DUSE_SYSTEM_NTIRPC=ON" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
