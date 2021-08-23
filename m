From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 3.2.3 -> 3.3.0
Date: Mon, 23 Aug 2021 08:02:26 +0000
Message-ID: <134998.rc693748758@nixpkgs.nixlore.dev>
In-Reply-To: <134998.rc693745633@nixpkgs.nixlore.dev>
References: <134998@nixpkgs.nixlore.dev> <134998.rc693745633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134998#discussion_r693748758
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gvproxy/default.nix b/pkgs/tools/networking/gvproxy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install bin/* -Dt $out/bin
> +    runHook postInstall
> +  '';

>  It is just building 3 binaries which buildGoModule can do, too.

And `ldflags`. And conditional `CGO` +  `GOOS`.

Staying with the makefile.
