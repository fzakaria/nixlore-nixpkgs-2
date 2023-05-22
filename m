From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: init at 1.2.2
Date: Mon, 22 May 2023 17:30:38 +0000
Message-ID: <230388.rc1200818345@nixpkgs.nixlore.dev>
In-Reply-To: <230388.rc1200779419@nixpkgs.nixlore.dev>
References: <230388@nixpkgs.nixlore.dev> <230388.rc1200779419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230388#discussion_r1200818345
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postConfigure
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/bin
> +    make
> +    cp iwasm $out/bin

Yes, my bad, I had `dontInstall = true;` in my first attempt, and then installed the binary in the build phase, which was wrong. I now removed `dontInstall = true;`, and just install the binary during the `installPhase`. Sorry, my bad.
