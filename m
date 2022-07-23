From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpm: download from GitHub releases instead of GitHub source code
Date: Sat, 23 Jul 2022 00:35:57 +0000
Message-ID: <181731.rc928055230@nixpkgs.nixlore.dev>
In-Reply-To: <181731.patch.74d7b7810ed2@nixpkgs.nixlore.dev>
References: <181731@nixpkgs.nixlore.dev> <181731.patch.74d7b7810ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181731#discussion_r928055230
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
> @@ -1,28 +1,26 @@
> [...]
>    dontBuild = true;
>  
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p ${placeholder "out"}/share/cpm/
> -    cp ./cmake/CPM.cmake ${placeholder "out"}/share/cpm/
> +    install -Dm644 ${src} ${placeholder "out"}/share/cpm/CPM.cmake

No need to use `${placeholder "out"}` inside shell script, `$out` as environment variable will work fine.
