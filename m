From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 23:42:51 +0000
Message-ID: <217428.rc1259011205@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1258888944@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1258888944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1259011205
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21135,6 +21138,7 @@ with pkgs;
>      else if name == "nblibc" then targetPackages.netbsdCross.libc or netbsdCross.libc
>      else if name == "wasilibc" then targetPackages.wasilibc or wasilibc
>      else if name == "relibc" then targetPackages.relibc or relibc
> +    else if stdenv.targetPlatform.isEmscripten then null

I'll remove this and set `libc = null`
