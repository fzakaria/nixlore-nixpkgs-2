From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Wed, 24 Mar 2021 18:40:37 +0000
Message-ID: <113940.rc600766406@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r600766406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
> @@ -53,11 +48,12 @@ buildGoModule {
> [...]
> +  # NOTE we don't package the upstream bee.service file because we generate
> +  # multiple service instances.
>    postInstall = ''
> -    mkdir -p $out/lib/systemd/system
> -    cp packaging/bee.service $out/lib/systemd/system/
> -    cp packaging/bee-get-addr $out/bin/
> -    chmod +x $out/bin/bee-get-addr
> +    rm -f $out/bin/bee-get-addr

```suggestion
    rm $out/bin/bee-get-addr
```
