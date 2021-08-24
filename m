From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Tue, 24 Aug 2021 09:09:28 +0000
Message-ID: <134965.rc694666129@nixpkgs.nixlore.dev>
In-Reply-To: <134965.rc693178528@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.rc693178528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r694666129
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # otherwise the tests fail
> +  preConfigure = "mkdir -p build";
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cd build
> +    cmake .. -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_PREFIX_PATH=$out

The thing is, there's no pkgconfig file, unless I'm mistaken. Could you point me to some other option?
