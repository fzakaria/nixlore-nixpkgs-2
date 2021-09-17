From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chonburi-font: init at unstable-2021-09-15
Date: Fri, 17 Sep 2021 06:30:04 +0000
Message-ID: <138131.rc710786427@nixpkgs.nixlore.dev>
In-Reply-To: <138131.rc710363844@nixpkgs.nixlore.dev>
References: <138131@nixpkgs.nixlore.dev> <138131.rc710363844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138131#discussion_r710786427
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanit/default.nix b/pkgs/data/fonts/kanit/default.nix
> @@ -12,12 +12,16 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/share/doc/${pname}/css/ $out/share/fonts/{opentype,truetype}
>  
>      cp $src/OFL.txt $src/documentation/{BRIEF.md,features.html} $out/share/doc/${pname}
>      cp $src/documentation/css/fonts.css $out/share/doc/${pname}/css
>      cp $src/fonts/otf/*.otf $out/share/fonts/opentype
>      cp $src/fonts/ttf/*.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall

Ouch. Edited the wrong file. I'm maintaining this file too so I was using it as reference. Since this is the case, I do think I'd prefer they stay similar; I will do as a separate commit.
