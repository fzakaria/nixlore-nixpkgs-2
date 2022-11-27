From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocprofiler: init at 5.3.3
Date: Sun, 27 Nov 2022 21:15:18 +0000
Message-ID: <203226.rc1033010650@nixpkgs.nixlore.dev>
In-Reply-To: <203226.patch.3ab335bc97ef@nixpkgs.nixlore.dev>
References: <203226@nixpkgs.nixlore.dev> <203226.patch.3ab335bc97ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203226#discussion_r1033010650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocprofiler/default.nix b/pkgs/development/libraries/rocprofiler/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs test/run.sh
> +    patchShebangs bin/*.sh
> +  '';
> +
> +  postInstall = ''
> +    patchelf --set-rpath ${lib.makeLibraryPath (finalAttrs.nativeBuildInputs ++ finalAttrs.buildInputs)}:$out/lib $out/lib/rocprofiler/librocprof-tool.so*

We cannot combine nativeBuildInputs with buildInputs because they have different arches when cross compiling.
