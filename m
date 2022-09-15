From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Thu, 15 Sep 2022 13:57:42 +0000
Message-ID: <187987.rc972023059@nixpkgs.nixlore.dev>
In-Reply-To: <187987.rc958618318@nixpkgs.nixlore.dev>
References: <187987@nixpkgs.nixlore.dev> <187987.rc958618318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187987#discussion_r972023059
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doCheck = false;
> +
> +  buildPhase = ''
> +    buildFlagsArray=(-v -p $NIX_BUILD_CORES -ldflags="-s -w -buildid=")
> +    runHook preBuild
> +    go build "''${buildFlagsArray[@]}" -o xray ./main
> +    runHook postBuild
> +  '';

I think it might be fine, but I haven't tested it yet
