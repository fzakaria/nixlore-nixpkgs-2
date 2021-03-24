From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 13:02:17 +0000
Message-ID: <117447.rc600455341@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600455341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  executableToolDepends = [ alex makeWrapper ];
> +  postInstall = ''
> +    mkdir -p $out/share/koka/v${version}
> +    cp -a lib $out/share/koka/v${version}
> +    cp -a contrib $out/share/koka/v${version}
> +    cp -a kklib $out/share/koka/v${version}
> +    wrapProgram "$out/bin/koka" \
> +      --argv0 "koka" \

Turns out, not necessary for `wrapProgram`:

<https://github.com/NixOS/nixpkgs/blob/0c51d091cb187512f2408ae9c41afb496e1c9404/pkgs/build-support/setup-hooks/make-wrapper.sh#L145>
