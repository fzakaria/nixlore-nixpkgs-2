From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: ensure gsetting schema is available
Date: Tue, 02 Aug 2022 21:32:11 +0000
Message-ID: <183969.rc936044467@nixpkgs.nixlore.dev>
In-Reply-To: <183969.patch.7d933d4c347e@nixpkgs.nixlore.dev>
References: <183969@nixpkgs.nixlore.dev> <183969.patch.7d933d4c347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183969#discussion_r936044467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -53,13 +55,16 @@ stdenv.mkDerivation rec {
>      install -Dm644 plugin.xml $out/share/java/
>      install -Dm644 build/jameica-icon.png $out/share/pixmaps/jameica.png
>      cp ${desktopItem}/share/applications/* $out/share/applications/
> +  '';
>  
> +  fixupPhase = ''

```suggestion
  postFixup = ''
```
we never want to overwrite such complicated and important phases
