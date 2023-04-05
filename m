From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 12:02:40 +0000
Message-ID: <224794.rc1158422707@nixpkgs.nixlore.dev>
In-Reply-To: <224794.patch.c5a3aeba6fe5@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev> <224794.patch.c5a3aeba6fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#discussion_r1158422707
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bilibili/default.nix b/pkgs/applications/video/bilibili/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r usr/share $out/share
> +    sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
> +    cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
> +    makeWrapper ${electron}/bin/electron $out/bin/bilibili \
> +      --argv0 "bilibili" \
> +      --add-flags "$out/opt/app.asar"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    cp -r usr/share $out/share
    sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
    cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
    makeWrapper ${electron}/bin/electron $out/bin/bilibili \
      --argv0 "bilibili" \
      --add-flags "$out/opt/app.asar"

    runHook postInstall
  '';
```
