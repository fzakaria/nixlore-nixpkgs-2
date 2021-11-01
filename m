From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: init at 4.4.5
Date: Mon, 01 Nov 2021 19:49:41 +0000
Message-ID: <142885.rc740485064@nixpkgs.nixlore.dev>
In-Reply-To: <142885.patch.7debd6df3a80@nixpkgs.nixlore.dev>
References: <142885@nixpkgs.nixlore.dev> <142885.patch.7debd6df3a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142885#discussion_r740485064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir $out
> +    mv usr/share opt $out
> +
> +    substituteInPlace $out/share/applications/whalebird.desktop \
> +      --replace '/opt/Whalebird' $out/bin
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/whalebird \
> +      --add-flags $out/opt/Whalebird/resources/app.asar

```suggestion
    makeWrapper ${electron}/bin/electron $out/bin/whalebird \
      --add-flags $out/opt/Whalebird/resources/app.asar
```
