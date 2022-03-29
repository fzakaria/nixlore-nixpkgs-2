From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Tue, 29 Mar 2022 13:04:59 +0000
Message-ID: <160246.rc837450467@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc816201761@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc816201761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r837450467
X-GitHub-Login: thiagokokada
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

Can you try to use `autoPatchelfHook` instead? Just add it as a `nativeBuildInputs = [ autoPatchelfHook ];` and remove this line.

It should work.
