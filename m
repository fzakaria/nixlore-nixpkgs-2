From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Thu, 12 Aug 2021 09:34:34 +0000
Message-ID: <130824.rc687550184@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r687550184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +                --prefix PATH : ${lib.makeBinPath buildInputs} \
> +                --run "cd '$VENTOY_PATH' || exit 1"
> +    makeWrapper "$VENTOY_PATH"/CreatePersistentImg.sh \
> +                "$out"/bin/ventoy-persistent \
> +                --prefix PATH : ${lib.makeBinPath buildInputs}
> +    makeWrapper "$VENTOY_PATH"/ExtendPersistentImg.sh \
> +                "$out"/bin/ventoy-extend-persistent \
> +                --prefix PATH : ${lib.makeBinPath buildInputs}

This can be deduped with for ``f in ... ; do ...; done``.
