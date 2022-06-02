From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:37:13 +0000
Message-ID: <173678.rc887811386@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.9d4be234f24c@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.9d4be234f24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887811386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
> @@ -0,0 +1,32 @@
> [...]
> +  overrideModAttrs = (_: {
> +    # No need to workaround -trimpath: it's not used in go-modules,
> +    # but do download `go generate`'s dependencies nonetheless.
> +    preBuild = ''
> +      set -x
> +      go generate ./loaders
> +      go generate ./graph
> +      set +x

```suggestion
```
