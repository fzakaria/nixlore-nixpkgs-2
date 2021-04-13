From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Tue, 13 Apr 2021 00:07:56 +0000
Message-ID: <119058.rc612030660@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r612030660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    sed -i "s|/usr/bin/kime|$out/bin/kime|" res/kime.desktop
> +    runHook postPatch
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +  dontWrapQtApps = true;
> +  buildPhase = ''
> +    runHook preBuild

I think we need to set ``KIME_MAKE_ARGS`` to ``-j$NIX_BUILD_CORES``
