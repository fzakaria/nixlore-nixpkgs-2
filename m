From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Mon, 13 Feb 2023 10:53:50 +0000
Message-ID: <216044.rc1104296396@nixpkgs.nixlore.dev>
In-Reply-To: <216044.rc1104145168@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.rc1104145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1104296396
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    fuse
> +    libgcrypt
> +    pkgconfig
> +    protobuf
> +    protobufc
> +    systemd
> +  ];
> +  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];

Yes, the install step tries to install systemd unit files for the irmd service into `$(SYSTEMD_UNITDIR)`.  I'm not entirely sure this is the best path for them; do you have better suggestions?  The nixpkgs systemd setup seems to pick up unit files from here.
