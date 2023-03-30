From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Thu, 30 Mar 2023 20:04:15 +0000
Message-ID: <223572.rc1153734699@nixpkgs.nixlore.dev>
In-Reply-To: <223572.patch.e75df8cd4eed@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev> <223572.patch.e75df8cd4eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#discussion_r1153734699
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/meshoptimizer/default.nix b/pkgs/development/libraries/meshoptimizer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  outputs = [ "bin" "dev" "lib" "out" ];
> +
> +  cmakeFlags = [
> +    "-DMESHOPT_BUILD_GLTFPACK=ON"
> +    "-DMESHOPT_BASISU_PATH=${basis_universal}"
> +  ] ++ lib.optional (!stdenv.hostPlatform.isStatic)
> +    "-DBUILD_SHARED_LIBS:BOOL=ON";

I have noticed, that that project does not use standardized cmake variables, so this needs to be changed to
`"-DMESHOPT_BUILD_SHARED_LIBS:BOOL=ON"`
