From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 21:56:12 +0000
Message-ID: <163352.rc822106370@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822106370
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    install -Dm755 irpf.jar "$BASEDIR/${pname}.jar"
> +    install -Dm644 Leia-me.htm offline.png online.png pgd-updater.jar "$BASEDIR"
> +
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +      --add-flags "-Dawt.useSystemAAFontSettings=on \
> +      -Dswing.aatext=true \
> +      -jar $BASEDIR/${pname}.jar" \

```suggestion
      --add-flags "-Dawt.useSystemAAFontSettings=on" \
      --add-flags "-Dswing.aatext=true" \
      --add-flags "-jar $BASEDIR/${pname}.jar" \
```

I find this makes it more clear that these flags are not directly being added to makeWrapper
