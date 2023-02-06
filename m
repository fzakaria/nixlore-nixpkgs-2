From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: init at 1.29.0
Date: Mon, 06 Feb 2023 04:33:59 +0000
Message-ID: <214870.rc1096935798@nixpkgs.nixlore.dev>
In-Reply-To: <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
References: <214870@nixpkgs.nixlore.dev> <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214870#discussion_r1096935798
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    preConfigure = ''
> +      substituteInPlace test/circt-reduce/test/annotation-remover.mlir --replace "/usr/bin/env" "${coreutils}/bin/env"
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      mv bin/{{fir,hls}tool,circt-{as,dis,lsp-server,opt,reduce,translate}} $out/bin

don't forget to add `runHook {pre,post}Install`
