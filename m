From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.30.0 -> 3.4.34.0
Date: Wed, 27 Sep 2023 21:35:19 +0000
Message-ID: <257299.rc1339246006@nixpkgs.nixlore.dev>
In-Reply-To: <257299.patch.dd414eadf576@nixpkgs.nixlore.dev>
References: <257299@nixpkgs.nixlore.dev> <257299.patch.dd414eadf576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257299#discussion_r1339246006
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -1,46 +1,47 @@
> [...]
> -    '';
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/java
> +    cp $src $out/share/java/ATLauncher.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/atlauncher \

```suggestion
    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
```

This line must match the `exec` in `desktopItems`
