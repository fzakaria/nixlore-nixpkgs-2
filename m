From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Sun, 25 Jul 2021 13:53:03 +0000
Message-ID: <130663.rc676150059@nixpkgs.nixlore.dev>
In-Reply-To: <130663.rc676055679@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.rc676055679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r676150059
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ] ++ (lib.optional withLingeling lingeling);
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DPicoSAT_INCLUDE_DIR=${lib.getDev picosat}/include/picosat"
> +    "-DBtor2Tools_INCLUDE_DIR=${lib.getDev btor2tools}/include/btor2parser"
> +    "-DBtor2Tools_LIBRARIES=${lib.getLib btor2tools}/lib/libbtor2parser${stdenv.hostPlatform.extensions.sharedLibrary}"
> +  ] ++ (lib.optional doCheck "-DTESTING=YES");

done
