From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Sat, 20 Feb 2021 23:04:05 +0000
Message-ID: <113817.rc579720857@nixpkgs.nixlore.dev>
In-Reply-To: <113817.rc579717892@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.rc579717892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r579720857
X-GitHub-Login: r-burns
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

It's definitely something we can look into, but I think for now I would prefer to just keep the bootstrap installation as simple as possible.  I expect the final user-facing rustc derivations will disallow references to these bootstrapping stages anyway, so it shouldn't make any difference in terms of closure size whether this uses split outputs.
