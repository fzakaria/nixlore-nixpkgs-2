From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagej: 150 -> 153
Date: Fri, 25 Jun 2021 10:26:58 +0000
Message-ID: <128077.rc658662529@nixpkgs.nixlore.dev>
In-Reply-To: <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
References: <128077@nixpkgs.nixlore.dev> <128077.patch.796ae067c4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128077#discussion_r658662529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -1,48 +1,65 @@
> [...]
> -      mkdir $out/bin
> -      makeWrapper ${jre}/bin/java $out/bin/imagej \
> -        --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share"
> +  # JAR files that are intended to be used by other packages
> +  # should go to $out/share/java.
> +  # (Some uses ij.jar as a library not as a standalone program.)
> +  installPhase = ''
> +    mkdir -p $out/share/java

```suggestion
    mkdir -p $out/share/java $out/bin
```
