From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Sun, 16 Apr 2023 18:01:19 +0000
Message-ID: <225904.rc1167988644@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.a707311db8c2@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.a707311db8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1167988644
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -1,35 +1,32 @@
> [...]
> -    substituteInPlace xsimd.pc.in \
> -      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
> -  '';
> +    ''
> +      runHook preCheck
> +      ./test/test_xsimd --source-file-exclude=${builtins.concatStringsSep "," filteredTests}
> +      runHook postCheck
> +    '';

Wait, this `--source-file-exclude` appears to be a no-op, I'm not sure what names I need to pass it
