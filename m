From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abuild: init at 3.7.0
Date: Sun, 29 Aug 2021 16:07:51 +0000
Message-ID: <136089.rc698036958@nixpkgs.nixlore.dev>
In-Reply-To: <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
References: <136089@nixpkgs.nixlore.dev> <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136089#discussion_r698036958
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    substituteInPlace ./Makefile \
> +      --replace '-Werror' '-Wno-error' \
> +      --replace 'chmod' 'echo'
> +  '';
> +
> +  installPhase = ''
> +    DESTDIR=$out make install
> +  '';

these can be replaced with `makeFlags`
