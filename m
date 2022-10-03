From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-emoji: 2.034 -> 2.038 [Unicode 15.0]
Date: Mon, 03 Oct 2022 23:46:07 +0000
Message-ID: <194105.rc986321005@nixpkgs.nixlore.dev>
In-Reply-To: <194105.patch.acdefc51821b@nixpkgs.nixlore.dev>
References: <194105@nixpkgs.nixlore.dev> <194105.patch.acdefc51821b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194105#discussion_r986321005
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -171,8 +171,10 @@ in
>      enableParallelBuilding = true;
>  
>      installPhase = ''
> +      runHook preInstall
>        mkdir -p $out/share/fonts/noto
> -      cp NotoColorEmoji.ttf fonts/NotoEmoji-Regular.ttf $out/share/fonts/noto

This seems right. There is a new black-and-white emoji font, discussed in https://github.com/googlefonts/noto-emoji/issues/390, but if that gets packaged it should probably be a separate package.
