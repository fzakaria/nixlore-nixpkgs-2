From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Thu, 22 Sep 2022 13:16:36 +0000
Message-ID: <186316.rc977643505@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r977643505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -56,7 +75,9 @@ in mkYarnPackage rec {
>  
>      # admin tools wrappers
>      for toolPath in $OUT_JS_DIR/tools/*; do
> -      makeWrapper '${nodejs}/bin/node' "$out/bin/${pname}-$(basename $toolPath .js)" \
> +      makeWrapper \
> +        '${nodejs}/bin/node' \
> +        "$out/bin/${pname}-$(basename $toolPath .js)" \

```suggestion
      makeWrapper '${nodejs}/bin/node' \
        "$out/bin/${pname}-$(basename $toolPath .js)" \
```
