From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: init at 1.05
Date: Mon, 07 Dec 2020 22:21:46 +0000
Message-ID: <104636.rc537877378@nixpkgs.nixlore.dev>
In-Reply-To: <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
References: <104636@nixpkgs.nixlore.dev> <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104636#discussion_r537877378
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkgs.unzip ];
> +  outputs = [ "out" "doc" ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''

If you just put `cd ./INCHI_API/libinchi/gcc` in `preBuild` then you don't need to overwrite the `buildPhase`.
