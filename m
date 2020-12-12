From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Sat, 12 Dec 2020 13:32:45 +0000
Message-ID: <106638.rc541577024@nixpkgs.nixlore.dev>
In-Reply-To: <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev> <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#discussion_r541577024
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sha256 = "1i6iidm5h8r9g801mvqxi2av03qdw3lr28056fv5ixnb5dq2wqim";
> +  };
> +
> +  meta = with lib; {
> +    inherit (anki.meta) license homepage description longDescription;
> +    name = "anki-bin";
> +    inherit version; # FIXME buildFHSUserEnv doesn't take a version argument
> +    platforms = with platforms; linux ++ darwin;

This only works on `x86_64-linux` and `x86_64-darwin` as the binary release contains binary code specific to these platforms - please reflect this in `meta.platforms` so Raspberry Pi lovers like me won't be confused :sparkling_heart:
