From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Wed, 08 Jun 2022 22:50:13 +0000
Message-ID: <173678.rc892925935@nixpkgs.nixlore.dev>
In-Reply-To: <173678.rc887811347@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.rc887811347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r892925935
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
> @@ -0,0 +1,32 @@
> +{ unzip }:
> +{
> +  overrideModAttrs = (_: {
> +    # No need to workaround -trimpath: it's not used in go-modules,
> +    # but do download `go generate`'s dependencies nonetheless.
> +    preBuild = ''
> +      set -x

I would have preferred to have this tracing on because it was not obvious where Go was failing, but I don't feel strongly about it so let's run without it until the next breakage ¯\_(ツ)_/¯
