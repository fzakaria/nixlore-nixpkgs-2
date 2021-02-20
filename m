From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Sat, 20 Feb 2021 22:31:26 +0000
Message-ID: <113817.rc579717892@nixpkgs.nixlore.dev>
In-Reply-To: <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r579717892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,152 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/ $out/lib/
> +    cp run_rustc/output/prefix/bin/cargo $out/bin/cargo
> +    cp run_rustc/output/prefix/bin/rustc_binary $out/bin/rustc
> +
> +    cp -r run_rustc/output/prefix/lib/* $out/lib/

Maybe we should move this to a separate output.
