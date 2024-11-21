From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:11:28 +0000
Message-ID: <237540.rc1852912589@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2452750543@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2452750543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852912589
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    mkdir --parents $out/share/
> +    cp -r bin/ $out/
> +    cp -r lib/ $out/
> +    cp -r etc/scripts $out/share/
> +    cp -r etc/syntax-highlighters $out/share/
> +    cp -r etc/prism.css $out/share/
> +    cp -r etc/prism.tex $out/share/
> +    cp -r etc/prism-eclipse-formatter.xml $out/share/

Nit
```suggestion
    cp -r bin/ lib/ -t $out/
    cp -r etc/{scripts,syntax-highlighters,prism{.css,.tex,-eclipse-formatter.xml} -t $out/share/
```
