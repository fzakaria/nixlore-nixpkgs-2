From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport,teleport.client: 4.2.11 -> 5.1.2
Date: Wed, 06 Jan 2021 13:16:23 +0000
Message-ID: <108487.rc552598488@nixpkgs.nixlore.dev>
In-Reply-To: <108487.patch.64d7dad3fa9c@nixpkgs.nixlore.dev>
References: <108487@nixpkgs.nixlore.dev> <108487.patch.64d7dad3fa9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108487#discussion_r552598488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -19,26 +19,23 @@ buildGoPackage rec {
> [...]
>  
> +  buildTargets = [ "full" ];
>    dontStrip = true;
>  
> -  meta = {
> +  postInstall = ''
> +    mkdir -p $client/bin
> +    cp $out/bin/tsh $client/bin

```suggestion
    install -Dm755 -t tsh $client/bin
```
