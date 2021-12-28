From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom: init at 1.3.1
Date: Tue, 28 Dec 2021 13:13:06 +0000
Message-ID: <152454.rc775902040@nixpkgs.nixlore.dev>
In-Reply-To: <152454.patch.4f209920e3af@nixpkgs.nixlore.dev>
References: <152454@nixpkgs.nixlore.dev> <152454.patch.4f209920e3af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152454#discussion_r775902040
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bugdom/default.nix b/pkgs/games/bugdom/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +    cmake --build build
> +  '';
> +
> +  installPhase = ''
> +    mv build $out
> +    makeWrapper $out/Bugdom $out/bin/Bugdom --run "cd $out"
> +  '';

All of these phases should run `runHook pre/postBuild/Configure/Install` in order to make overriding easier.

Alternatively, you could also use `postConfigure` instead of `configurePhase`, and the same for build and install.
