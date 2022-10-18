From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deheader: init at 1.8
Date: Tue, 18 Oct 2022 15:44:46 +0000
Message-ID: <188442.rc998415274@nixpkgs.nixlore.dev>
In-Reply-To: <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
References: <188442@nixpkgs.nixlore.dev> <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188442#discussion_r998415274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/deheader/default.nix b/pkgs/development/tools/misc/deheader/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/man/man1}
> +    install -m 755 ./deheader $out/bin
> +    install -m 644 ./deheader.1 $out/share/man/man1

```suggestion
    install -Dm755 ./deheader -t $out/bin
    installManPage deheader.1
```
top of mind, mind be -d
