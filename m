From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-nexus: init at 1.1.4, nixos/matrix-nexus: init module
Date: Sun, 13 Dec 2026 00:47:51 +0000
Message-ID: <589765.rc4901519927@nixpkgs.nixlore.dev>
In-Reply-To: <589765.rc4901494120@nixpkgs.nixlore.dev>
References: <589765@nixpkgs.nixlore.dev> <589765.rc4901494120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589765#discussion_r4901519927
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-nexus/wrap-pkg-config.nix b/pkgs/by-name/ma/matrix-nexus/wrap-pkg-config.nix
> @@ -0,0 +1,30 @@
> [...]
> +    gtk3
> +    libx11
> +    libxi
> +  ];
> +
> +  installPhase = ''
> +    makeWrapper ${pkg-config-unwrapped}/bin/pkg-config $out/bin/pkg-config \
> +      --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH"

That change doesn't build for me. I'm not too familiar with how this works though, so maybe I'm doing something wrong.
