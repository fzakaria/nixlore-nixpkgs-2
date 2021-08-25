From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.21
Date: Wed, 25 Aug 2021 15:04:12 +0000
Message-ID: <135454.rc695845137@nixpkgs.nixlore.dev>
In-Reply-To: <135454.rc695677002@nixpkgs.nixlore.dev>
References: <135454@nixpkgs.nixlore.dev> <135454.rc695677002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135454#discussion_r695845137
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin-native/default.nix b/pkgs/development/compilers/kotlin-native/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ makeWrapper ] ;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv * $out
> +
> +    for p in $(ls $out/bin); do

I took a closer look and as it turns out, it is sufficient just to wrap the `run_konan` binary.
