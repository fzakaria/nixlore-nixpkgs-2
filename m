From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.4.3
Date: Mon, 24 Jan 2022 20:30:11 +0000
Message-ID: <148154.rc791126994@nixpkgs.nixlore.dev>
In-Reply-To: <148154.rc791103741@nixpkgs.nixlore.dev>
References: <148154@nixpkgs.nixlore.dev> <148154.rc791103741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148154#discussion_r791126994
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = [ alsa-lib gtk3 libxshmfence mesa nss ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = ''
> +    dpkg-deb -x ${src} ./
> +  '';

Not clear of the obtained error:

```
·> nix-build -A morgen                                                                                     [0/161]
this derivation will be built:
  /nix/store/kv86q2snk9z8ylkanr2j21jc1aa8i10x-morgen-2.4.3.drv
building '/nix/store/kv86q2snk9z8ylkanr2j21jc1aa8i10x-morgen-2.4.3.drv'...
unpacking sources
unpacking source archive /nix/store/pm1sjk6q9zg4alqmnlwc23sh9lmz07d1-morgen-2.4.3.deb
unpacker produced multiple directories
error: builder for '/nix/store/kv86q2snk9z8ylkanr2j21jc1aa8i10x-morgen-2.4.3.drv' failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pm1sjk6q9zg4alqmnlwc23sh9lmz07d1-morgen-2.4.3.deb
       > unpacker produced multiple directories
       For full logs, run 'nix log /nix/store/kv86q2snk9z8ylkanr2j21jc1aa8i10x-morgen-2.4.3.drv'
```
