From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 20:35:39 +0000
Message-ID: <217428.rc1258888944@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258888944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21135,6 +21138,7 @@ with pkgs;
>      else if name == "nblibc" then targetPackages.netbsdCross.libc or netbsdCross.libc
>      else if name == "wasilibc" then targetPackages.wasilibc or wasilibc
>      else if name == "relibc" then targetPackages.relibc or relibc
> +    else if stdenv.targetPlatform.isEmscripten then null

why is emscripten special from all the others, why is `stdenv.targetPlatform.libc` not null on emscripten
