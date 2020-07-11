From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Sat, 11 Jul 2020 13:12:54 +0000
Message-ID: <89433.rc453193834@nixpkgs.nixlore.dev>
In-Reply-To: <89433.rc453193466@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.rc453193466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r453193834
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v1.1.2";
> +    sha256 = "12i050vs35iiblxga43zrj7xwbaisv3mq55y9ikagkr8pj1vmq53";
> +  };
> +
> +  buildPhase = ''
> +  	${bash}/bin/bash src/configure
> +  	make -C src
> +  '';

Not overriding standard build phases usually is better. In this case it would for example fix cross compiling.
