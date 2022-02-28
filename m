From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Mon, 28 Feb 2022 22:30:21 +0000
Message-ID: <160246.rc816300441@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc816201761@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc816201761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r816300441
X-GitHub-Login: ckiee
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

You can put it in `installPhase`, next to where my other review about `install` is.
