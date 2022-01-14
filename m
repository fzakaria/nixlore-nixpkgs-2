From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Fri, 14 Jan 2022 18:38:30 +0000
Message-ID: <155020.rc785071305@nixpkgs.nixlore.dev>
In-Reply-To: <155020.rc785060350@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev> <155020.rc785060350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#discussion_r785071305
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -1,93 +1,132 @@
> [...]
> -    platforms = [ "x86_64-linux" ];
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    '';
>    };
> -}
> +in if stdenv.isLinux then linux else darwin

fixed in 7f6bca5
