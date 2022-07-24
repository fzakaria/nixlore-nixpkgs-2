From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Sun, 24 Jul 2022 07:04:00 +0000
Message-ID: <182432.rc928207531@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc928165624@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc928165624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r928207531
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    description = "A browser using the SerenityOS LibWeb engine with a Qt GUI";
> +    homepage = "https://github.com/awesomekling/ladybird";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.x86_64 ++ platforms.i686;

Looks like SerenityOS [_can_ be built on darwin](https://github.com/SerenityOS/serenity/blob/master/Documentation/BuildInstructionsMacOS.md), so I put that in `broken` instead. I also updated `platforms` to unix only
