From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cowsay: 3.03+dfsg2 -> 3.0.4
Date: Wed, 26 May 2021 09:39:02 +0000
Message-ID: <124394.rc639564204@nixpkgs.nixlore.dev>
In-Reply-To: <124394.rc639299953@nixpkgs.nixlore.dev>
References: <124394@nixpkgs.nixlore.dev> <124394.rc639299953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124394#discussion_r639564204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
> @@ -1,34 +1,44 @@
> [...]
> -    install -m644 cowsay.1 $out/man/man1/cowsay.1
> -    ln -s cowsay.1 $out/man/man1/cowthink.1
> -    install -m644 cows/* -t $out/share/cows/
> +    runHook preInstall
> +    install -Dm755 cowsay $out/bin/cowsay
> +    ln -s $out/bin/cowsay $out/bin/cowthink
> +    ln -s cowsay.1 cowthink.1
> +    installManPage cowsay.1 cowthink.1

If you want to keep multiple outputs (I don't see why) you have to use `$man` instead of `$out`.
