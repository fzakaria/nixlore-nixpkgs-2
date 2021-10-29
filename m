From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pixeluvo: init at 1.6.0-2
Date: Fri, 29 Oct 2021 16:19:09 +0000
Message-ID: <143449.rc739375194@nixpkgs.nixlore.dev>
In-Reply-To: <143449@nixpkgs.nixlore.dev>
References: <143449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143449#discussion_r739375194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixeluvo/default.nix b/pkgs/applications/graphics/pixeluvo/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +    mv $out/opt/pixeluvo/pixeluvo.png $out/share/pixmaps/
> +
> +    substituteInPlace $out/share/applications/pixeluvo.desktop \
> +      --replace '/opt/pixeluvo/pixeluvo.png' pixeluvo
> +
> +    makeWrapper $out/opt/pixeluvo/bin/Pixeluvo64 \
> +      $out/bin/pixeluvo \

```suggestion
    makeWrapper $out/opt/pixeluvo/bin/Pixeluvo64 $out/bin/pixeluvo \
```

This is the usual syntax that is used.
