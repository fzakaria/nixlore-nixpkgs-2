From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 01:15:07 +0000
Message-ID: <160192.rc807451909@nixpkgs.nixlore.dev>
In-Reply-To: <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r807451909
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru.updateScript = [ ./update.sh ];
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';
> +
> +  buildInputs = [ jq peco ];

Since these get wrapped directly into `$PATH` already, you don't need to set `buildInputs`. That is only used at build time, see https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies
