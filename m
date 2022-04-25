From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Mon, 25 Apr 2022 17:26:38 +0000
Message-ID: <167220.rc857863001@nixpkgs.nixlore.dev>
In-Reply-To: <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r857863001
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin $out/lib $out/dist/utf8
> +    mkdir -p $out/lib/pkgconfig $out/include
> +
> +    # We cannot set SUID for gtmsecshr, it has to be done using Nix Security Wrapper
> +    cd $out/dist
> +    mv gtmsecshr gtmsecshr.nosuid
> +    ln -rfs /run/wrappers/bin/gtmsecshr .

@ajs124 is there any better way of doing this? This simply assumes that the wrapper is there (module enabled).

I can only think of creating yet another wrapper (to replace this symlink) that would detect if the SUID wrapper is available and either call it or fail. Is there any other way?
