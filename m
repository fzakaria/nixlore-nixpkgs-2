From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: add updateScript
Date: Wed, 22 Sep 2021 12:14:49 +0000
Message-ID: <138776.rc713878599@nixpkgs.nixlore.dev>
In-Reply-To: <138776.patch.524befd61049@nixpkgs.nixlore.dev>
References: <138776@nixpkgs.nixlore.dev> <138776.patch.524befd61049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138776#discussion_r713878599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -0,0 +1,31 @@
> [...]
> +SPEC_SHA256=$(nix-prefetch-url --quiet --unpack https://github.com/fluxcd/flux2/releases/download/${LATEST_TAG}/manifests.tar.gz)
> +
> +setKV () {
> +  sed -i "s/$1 = \".*\"/$1 = \"$2\"/" ./default.nix
> +}
> +
> +setKV version ${LATEST_VERSION}
> +setKV pkgSha256 ${PKG_SHA256}

```suggestion
setKV sha256 ${PKG_SHA256}
```
