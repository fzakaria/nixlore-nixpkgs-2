From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Tue, 16 Nov 2021 16:06:12 +0000
Message-ID: <140847.rc750429699@nixpkgs.nixlore.dev>
In-Reply-To: <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r750429699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p $out/bin
> +    cp ./time-ghc-modules $out/bin/time-ghc-modules
> +    wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]} \
> +                                          --set PROCESS_SCRIPT $out/lib/process \
> +                                          --set HTML_FILE $out/lib/index.html

This shouldn't be indented so gar to the right. If you do a \ before --prefix the lines are much shorter.
