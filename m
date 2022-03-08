From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 21:59:39 +0000
Message-ID: <163352.rc822108847@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822108847
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    install -Dm755 irpf.jar "$BASEDIR/${pname}.jar"
> +    install -Dm644 Leia-me.htm offline.png online.png pgd-updater.jar "$BASEDIR"
> +
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +      --add-flags "-Dawt.useSystemAAFontSettings=on \
> +      -Dswing.aatext=true \
> +      -jar $BASEDIR/${pname}.jar" \
> +      --prefix _JAVA_AWT_WM_NONREPARENTING=1 AWT_TOOLKIT=MToolkit

```suggestion
      --set _JAVA_AWT_WM_NONREPARENTING 1 \
      --set AWT_TOOLKIT MToolkit
```

see arguments here https://github.com/NixOS/nixpkgs/blob/c8b5c9526415905e90e3a64586ebecc55a2827dd/pkgs/build-support/setup-hooks/make-wrapper.sh.
