From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Wed, 10 Nov 2021 01:18:51 +0000
Message-ID: <145031.rc746173067@nixpkgs.nixlore.dev>
In-Reply-To: <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev> <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#discussion_r746173067
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,47 +1,45 @@
> [...]
>  
> -  src = fetchurl { inherit url sha256; };
> -  sourceRoot = ".";
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> -  buildInputs = [ stdenv.cc.cc.lib ];
> +  nativeBuildInputs = [ gnugrep p7zip ];

not really a big fan of depending on one 7zip fork to compile another, but i'm not sure what can be done here
