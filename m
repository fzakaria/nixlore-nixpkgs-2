From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-colors: init at 3.0.1
Date: Mon, 12 Jul 2021 04:19:00 +0000
Message-ID: <129972.rc667613522@nixpkgs.nixlore.dev>
In-Reply-To: <129972.rc667540043@nixpkgs.nixlore.dev>
References: <129972@nixpkgs.nixlore.dev> <129972.rc667540043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129972#discussion_r667613522
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-colors/default.nix b/pkgs/applications/misc/terminal-colors/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    patchShebangs .
> +    help2man -n 'display terminal colors' -N ./$name > $name.1
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $man/share/man/man1
> +    install -m755 ./$name $out/bin
> +    install -m644 ./$name.1 $man/share/man/man1

Today I learned. Thanks. Adjusted.
