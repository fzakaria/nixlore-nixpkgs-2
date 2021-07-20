From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Tue, 20 Jul 2021 01:12:57 +0000
Message-ID: <130617.rc672737040@nixpkgs.nixlore.dev>
In-Reply-To: <130617.patch.9050f3a37e0a@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.patch.9050f3a37e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r672737040
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1w6l9pgs4n4nnk3h40y346bf6j3v4j4h1qnhj5dwlbwdxiqpd9gs";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out $out/bin $out/lib
> +    cp -r moonraker $out/lib
> +
> +    echo -e "#!/bin/sh\nexec ${pythonEnv}/bin/python $out/lib/moonraker/moonraker.py \"\$@\"" > $out/bin/moonraker

Why don't you just use `patchShebangs`?
