From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: init at 0.157.0
Date: Fri, 12 Aug 2022 16:44:16 +0000
Message-ID: <186309.rc944640619@nixpkgs.nixlore.dev>
In-Reply-To: <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev> <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309#discussion_r944640619
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share/lib"
> +    cp -a "$src" "$out/share/lib/komga.jar"
> +    makeWrapper ${jdk11_headless}/bin/java $out/bin/komga --add-flags "-jar $out/share/lib/komga.jar"
> +  '';

We can avoid copying the jar here (h/t [`bundletool`](https://github.com/NixOS/nixpkgs/blob/365557e0431c60cba097e678fd7c0ddbb3afd9db/pkgs/development/tools/bundletool/default.nix#L18):

```suggestion
  installPhase = ''
    runHook preInstall
    makeWrapper ${jdk11_headless}/bin/java $out/bin/komga --add-flags "-jar $src"
    runHook postInstall
  '';
```

(Also, you forgot the hooks :)
