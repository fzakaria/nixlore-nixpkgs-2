From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Mon, 09 Nov 2020 03:47:28 +0000
Message-ID: <103037.rc519538363@nixpkgs.nixlore.dev>
In-Reply-To: <103037.patch.472b6f4f3308@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.patch.472b6f4f3308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519538363
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,42 @@
> [...]
> +  buildInputs = [ libsecret ];
>  
> -    cp -r usr/lib/protonmail/bridge/protonmail-bridge $out/lib
> -    cp -r usr/share $out
> -
> -    ln -s $out/lib/protonmail-bridge $out/bin/protonmail-bridge
> +  buildPhase = ''
> +    make build-nogui

```suggestion
    make BRIDGE_APP_VERSION='${version}' build-nogui
```

Changes the version from

```
ProtonMail Bridge version 1.4.0-git () 2020-11-09T03:35:16+0000
```

To

```
ProtonMail Bridge version 1.4.5 () 2020-11-09T03:45:57+0000
```
