From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 14:56:10 +0000
Message-ID: <180299.rc917276618@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917276618
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +  nativeBuildInputs = if stdenvNoCC.isLinux then [ autoPatchelfHook ] else [];
> +  buildInputs = [ unzip openssl ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 ./bun-${dist.shortName}-${dist.arch}/bun $out/bin

you are copying the binary as $out/bin instead of $out/bin/bun
