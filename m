From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 01:54:17 +0000
Message-ID: <130617.rc673604228@nixpkgs.nixlore.dev>
In-Reply-To: <130617.rc672737040@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.rc672737040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673604228
X-GitHub-Login: zhaofengli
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

Hmm, I'm not sure how to then add it to `bin` without using yet another wrapper. This seems simpler than doing two steps.
