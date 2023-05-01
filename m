From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Mon, 01 May 2023 21:45:43 +0000
Message-ID: <227588.rc1181917285@nixpkgs.nixlore.dev>
In-Reply-To: <227588.patch.2465ddb85b90@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev> <227588.patch.2465ddb85b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#discussion_r1181917285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jitsi-excalidraw/default.nix b/pkgs/servers/jitsi-excalidraw/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -r {node_modules,dist} $out/share
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${nodejs}/bin/node $out/bin/${pname} \

```suggestion
    makeWrapper ${nodejs}/bin/node $out/bin/jitsi-excalidraw-backend \
```
