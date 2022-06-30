From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: add support for aarch64 platforms
Date: Thu, 30 Jun 2022 01:12:09 +0000
Message-ID: <179649.rc910523498@nixpkgs.nixlore.dev>
In-Reply-To: <179649.patch.7d072a2e4437@nixpkgs.nixlore.dev>
References: <179649@nixpkgs.nixlore.dev> <179649.patch.7d072a2e4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179649#discussion_r910523498
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -60,58 +70,84 @@ stdenv.mkDerivation rec {
> [...]
>    hardeningDisable = [
>      "bindnow"
>      "relro"
>    ];
>  
> -  postInstall = "ln -s $out/bin/aegisub-* $out/bin/aegisub";
> +  patchPhase = lib.optionalString (!useBundledLuaJIT) ''
> +    substituteInPlace CMakeLists.txt \

First, it should be `postPatch`.

Second, IMHO it is so huge you should use a patch.
