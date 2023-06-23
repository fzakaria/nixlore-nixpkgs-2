From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 11:35:54 +0000
Message-ID: <239349.rc1239712749@nixpkgs.nixlore.dev>
In-Reply-To: <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239712749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/inkscape/extensions
> +    make install DESTDIR=$out PREFIX=

It would probably be saner to just use `PREFIX` and patch udevdir to use PREFIX (ideally upstream). See https://github.com/NixOS/nixpkgs/issues/65718. Then we could use the default `installPhase` and pass the path with:

```nix
makeFlags = [
  "PREFIX=${placeholder "out"}"
];
```
