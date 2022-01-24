From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.4.3
Date: Mon, 24 Jan 2022 22:09:22 +0000
Message-ID: <148154.rc791191156@nixpkgs.nixlore.dev>
In-Reply-To: <148154.rc791103741@nixpkgs.nixlore.dev>
References: <148154@nixpkgs.nixlore.dev> <148154.rc791103741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148154#discussion_r791191156
X-GitHub-Login: IvarWithoutBones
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

> Now, the question is, what is the main benefit of using unpackCmd? Just curious, because I generally use unpackPhase and never used unpackCmd before.

I think it appends to `unpackPhase` instead over overriding it entirely, so the `preUnpack` and `postUnpack` hooks get  ran automatically without you having to type it all out. Realistically not running those won't really influence anything, but dependencies could potentially use them. Not a very important thing, but I think it's good practice to use.

My suggestion was a bit wrong though, it should've been something like:
```nix
  unpackCmd = ''
    dpkg-deb -x ${src} ./morgen-${version}
  '';
```

`sourceRoot` gets set automatically if there's any subdirectory, instead of extracting it to `.`
