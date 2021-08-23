From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 3.2.3 -> 3.3.0
Date: Mon, 23 Aug 2021 07:57:42 +0000
Message-ID: <134998.rc693745633@nixpkgs.nixlore.dev>
In-Reply-To: <134998.patch.47ea90f281a8@nixpkgs.nixlore.dev>
References: <134998@nixpkgs.nixlore.dev> <134998.patch.47ea90f281a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134998#discussion_r693745633
X-GitHub-Login: SuperSandro2000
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

I don't think we need to use the upstream makefile. It is just building 3 binaries which buildGoModule can do, too.
