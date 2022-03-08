From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 22:00:32 +0000
Message-ID: <163352.rc822109500@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822109500
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out/share/icons/hicolor/128x128/apps"
> +    mkdir -p "$out/share/applications"
> +    mkdir -p "$out/share/licenses/${pname}"
> +    mkdir -p "$out/share/${pname}"
> +    mkdir "$out/bin"
> +    BASEDIR="$out/share/${pname}"

```suggestion
    BASEDIR="$out/share/${pname}"
    mkdir -p "$BASEDIR"
```

I think placing the mkdirs where needed is neater (also `install -D` makes directories when target directory is specified)
