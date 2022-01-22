From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mblock-mlink: init at 1.2.0
Date: Sat, 22 Jan 2022 19:12:59 +0000
Message-ID: <156189.rc790175660@nixpkgs.nixlore.dev>
In-Reply-To: <156189.patch.84fe9e42ff55@nixpkgs.nixlore.dev>
References: <156189@nixpkgs.nixlore.dev> <156189.patch.84fe9e42ff55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156189#discussion_r790175660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mblock-mlink/default.nix b/pkgs/development/tools/mblock-mlink/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    echo $out/usr/local/makeblock/mLink/mnode $out/usr/local/makeblock/mLink/app.js > $out/bin/mlink

```suggestion
    echo $out/usr/makeblock/mLink/mnode $out/usr/makeblock/mLink/app.js > $out/bin/mlink
```
and please move the files. local is reserved for manually installed things outside of your package manager.
