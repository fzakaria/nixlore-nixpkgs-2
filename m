From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: add support for aarch64 platforms
Date: Thu, 30 Jun 2022 02:25:44 +0000
Message-ID: <179649.rc910549966@nixpkgs.nixlore.dev>
In-Reply-To: <179649.rc910523498@nixpkgs.nixlore.dev>
References: <179649@nixpkgs.nixlore.dev> <179649.rc910523498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179649#discussion_r910549966
X-GitHub-Login: wegank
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

Using a patch instead now.
