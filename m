From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udpt: 2017-09-27 -> 3.1.1
Date: Tue, 21 Jul 2020 12:22:45 +0000
Message-ID: <93586.rc458054102@nixpkgs.nixlore.dev>
In-Reply-To: <93586.patch.282c55808433@nixpkgs.nixlore.dev>
References: <93586@nixpkgs.nixlore.dev> <93586.patch.282c55808433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93586#discussion_r458054102
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
> @@ -1,45 +1,21 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out/bin $out/etc/
> -    cp udpt $out/bin
> -    cp ../udpt.conf $out/etc/
> -    # without this, the resulting binary is unstripped.
> -    runHook postInstall
> +  postInstall = ''
> +    install -D udpt.toml $out/usr/lib/udpt/udpt.toml

```suggestion
    install -D udpt.toml $out/lib/udpt/udpt.toml
```
