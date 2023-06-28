From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.3.2
Date: Wed, 28 Jun 2023 17:10:40 +0000
Message-ID: <240375.rc1245528720@nixpkgs.nixlore.dev>
In-Reply-To: <240375.patch.15bcd972ccd4@nixpkgs.nixlore.dev>
References: <240375@nixpkgs.nixlore.dev> <240375.patch.15bcd972ccd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240375#discussion_r1245528720
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${src} $out/bin/tailwindcss
> +    chmod 755 $out/bin/tailwindcss

```suggestion
    install ${src} -Dm 755 "$out/bin/tailwindcss"
```
