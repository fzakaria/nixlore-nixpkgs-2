From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Sun, 08 May 2022 23:29:11 +0000
Message-ID: <163400.rc867555684@nixpkgs.nixlore.dev>
In-Reply-To: <163400.patch.1d7778668a94@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.patch.1d7778668a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867555684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # OSRMT will be available in the 'dist' folder.
> +    ant app.client.assemble
> +  '';
> +
> +  installPhase = ''
> +    install -d $out/bin $out/opt
> +
> +    ${libarchive}/bin/bsdtar --extract --file ./dist/osrmt.desktop.zip --directory $out/opt

```suggestion
    bsdtar --extract --file ./dist/osrmt.desktop.zip --directory $out/opt
```
Please use nativeBUildInputs.
