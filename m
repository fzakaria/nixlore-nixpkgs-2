From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connect-tunnel: init at 12.41.01005
Date: Tue, 12 Oct 2021 17:46:44 +0000
Message-ID: <141373.rc727363251@nixpkgs.nixlore.dev>
In-Reply-To: <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev> <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373#discussion_r727363251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/connect-tunnel/default.nix b/pkgs/applications/networking/connect-tunnel/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    tar -xf $src
> +    # Name is different between 32/64 bit
> +    ls . | grep ConnectTunnel*.tar.bz2 | xargs tar -xf

```suggestion
    ls ConnectTunnel*.tar.bz2 | xargs tar -xf
```
