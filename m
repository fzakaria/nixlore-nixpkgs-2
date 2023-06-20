From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Tue, 20 Jun 2023 20:44:51 +0000
Message-ID: <237892.rc1235808897@nixpkgs.nixlore.dev>
In-Reply-To: <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1235808897
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  installPhase = ''
> +    cmake --build . --target=install
> +    mkdir -p "$out/lib"
> +    mkdir "$out/bin"
> +    cp build/vm/*.so* "$out/lib/"
> +    cp build/vm/pharo "$out/bin/.pharo"
> +    cat >"$out/bin/pharo" <<EOF

This should be possible using wrapProgram / makeWrapper. See the nixpkgs manual and other derivations for some info
