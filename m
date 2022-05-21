From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sat, 21 May 2022 23:18:16 +0000
Message-ID: <173885.rc878770823@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878770823
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath deps} \
> +  '';
> +
> +  # Install only the interesting files
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 airgeddon.sh "$out/bin/airgeddon"
> +    install -Dm 644 LICENSE "$out/share/licenses/airgeddon/LICENSE"

I don't think this is necessary since the license is already specified in the metadata of the derivation, right below.
