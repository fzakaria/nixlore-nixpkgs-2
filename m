From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rymcast: init at 1.0.6
Date: Sat, 29 May 2021 01:19:58 +0000
Message-ID: <123830.rc641870005@nixpkgs.nixlore.dev>
In-Reply-To: <123830.patch.b8b78dfcc91e@nixpkgs.nixlore.dev>
References: <123830@nixpkgs.nixlore.dev> <123830.patch.b8b78dfcc91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123830#discussion_r641870005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rymcast/default.nix b/pkgs/applications/audio/rymcast/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ alsaLib curl gtk3 stdenv.cc.cc.lib webkitgtk zenity ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp RYMCast "$out/bin/"
> +    wrapProgram "$out/bin/RYMCast" \
> +        --set PATH "${lib.makeBinPath [ zenity ]}"

```suggestion
      --set PATH "${lib.makeBinPath [ zenity ]}"
```
