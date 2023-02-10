From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: init at 0.3.11
Date: Fri, 10 Feb 2023 00:34:45 +0000
Message-ID: <214014.rc1102161755@nixpkgs.nixlore.dev>
In-Reply-To: <214014.patch.1fe9b60df985@nixpkgs.nixlore.dev>
References: <214014@nixpkgs.nixlore.dev> <214014.patch.1fe9b60df985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214014#discussion_r1102161755
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oxigraph/default.nix b/pkgs/servers/oxigraph/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-Yqn6hwejg6LzcqW0MiUN3tqrOql6cpu/5plaOz+2/ns=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook
> +  ] ++ lib.optional stdenv.isDarwin rustfmt;

Just remove rustfmt, It's optional (and does no good other than suppressing a few lines of harmless build log).
