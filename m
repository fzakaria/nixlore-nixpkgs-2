From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdoctor: init at 1.0.1
Date: Fri, 01 Sep 2023 13:33:17 +0000
Message-ID: <252621.rc1313036278@nixpkgs.nixlore.dev>
In-Reply-To: <252621.patch.5a92cd60bf39@nixpkgs.nixlore.dev>
References: <252621@nixpkgs.nixlore.dev> <252621.patch.5a92cd60bf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252621#discussion_r1313036278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kdoctor/default.nix b/pkgs/development/tools/kdoctor/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    unzip $src -x META-INF/*
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m 0755 kdoctor $out/bin

```suggestion
    install -Dm755 kdoctor -t $out/bin/
```
