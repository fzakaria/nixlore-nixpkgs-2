From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 09:37:53 +0000
Message-ID: <139829.rc718334123@nixpkgs.nixlore.dev>
In-Reply-To: <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718334123
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    install -Dm755 {rar,unrar} -t "$out/bin"
> +    install -Dm755 default.sfx -t "$out/lib"
> +    install -Dm644 {acknow.txt,license.txt} -t "$out/share/doc/rar"
> +    install -Dm644 rarfiles.lst -t "$out/etc"
> +
> +    install -Dm644 ${manSrc} "$out/share/man/man1/rar.1"
> +
> +    runHook postCheck

```suggestion
    runHook postInstall
```
