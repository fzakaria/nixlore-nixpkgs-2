From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-colors: init at 3.0.1
Date: Sun, 11 Jul 2021 22:02:45 +0000
Message-ID: <129972.rc667541283@nixpkgs.nixlore.dev>
In-Reply-To: <129972.rc667540043@nixpkgs.nixlore.dev>
References: <129972@nixpkgs.nixlore.dev> <129972.rc667540043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129972#discussion_r667541283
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

I do not thing it wins much. I still need to create directory for $out/bin.
