From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpm: download from GitHub releases instead of GitHub source code
Date: Sat, 23 Jul 2022 08:45:50 +0000
Message-ID: <181731.rc928098133@nixpkgs.nixlore.dev>
In-Reply-To: <181731.patch.74d7b7810ed2@nixpkgs.nixlore.dev>
References: <181731@nixpkgs.nixlore.dev> <181731.patch.74d7b7810ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181731#discussion_r928098133
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
> @@ -1,28 +1,26 @@
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p ${placeholder "out"}/share/cpm/
> -    cp ./cmake/CPM.cmake ${placeholder "out"}/share/cpm/
> +    mkdir -p $out/share/cpm/
> +    install -Dm644 $src $out/share/cpm/CPM.cmake

Ah, I didn't notice before, `install -D` will create `$out/share/cpm`, so you don't need the `mkdir`.
