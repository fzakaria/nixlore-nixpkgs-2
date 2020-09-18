From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: init at 0.13.6
Date: Fri, 18 Sep 2020 12:58:50 +0000
Message-ID: <98177.rc490931097@nixpkgs.nixlore.dev>
In-Reply-To: <98177.rc490908903@nixpkgs.nixlore.dev>
References: <98177@nixpkgs.nixlore.dev> <98177.rc490908903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98177#discussion_r490931097
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/sameboy/default.nix b/pkgs/misc/emulators/sameboy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sed 's/-Werror //g' -i Makefile
> +    sed 's@"libgtk-3.so"@"${gtk3}/lib/libgtk-3.so"@g' -i OpenDialog/gtk.c
> +  '';
> +
> +  installPhase = ''
> +    pushd build/bin/SDL
> +    install -Dm755 sameboy $out/bin/sameboy
> +    rm sameboy

That's not the role of this `rm`. The goal here is to avoid `*` matching the binary itself, copying only the rest. Should I add a comment to this effect? Or maybe there's a more idiomatic way of achieving this?
