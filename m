From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Mon, 28 Feb 2022 20:03:45 +0000
Message-ID: <160246.rc816211594@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc816201761@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc816201761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r816211594
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -m755 -D ${src} $out/bin/droidmote
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/droidmote

hm, I'm actually not able to figureout how to put that inside another function, could u pls explain?
