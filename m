From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 16 Jan 2023 03:58:01 +0000
Message-ID: <209770.rc1070809986@nixpkgs.nixlore.dev>
In-Reply-To: <209770.rc1070779460@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.rc1070779460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1070809986
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    pkg-config
> +    libtool
> +  ];
> +
> +  preConfigure = "./bootstrap";

Indeed, `autoreconfHook` would be more idiomatic. That's all the bootstrap script seems to do, so we can drop it and remove its dependencies from `nativeBuildInputs`.
