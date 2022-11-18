From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claper: init at 1.1.1
Date: Fri, 18 Nov 2022 01:19:56 +0000
Message-ID: <201607.rc1025897876@nixpkgs.nixlore.dev>
In-Reply-To: <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
References: <201607@nixpkgs.nixlore.dev> <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201607#discussion_r1025897876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/claper/default.nix b/pkgs/servers/web-apps/claper/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +in
> +beamPackages.mixRelease {
> +  inherit pname version src mixFodDeps;
> +
> +  nativeBuildInputs = [ nodejs ];
> +
> +  postBuild = ''
> +    export NODE_OPTIONS=--openssl-legacy-provider # required for webpack compatibility with OpenSSL 3 (https://github.com/webpack/webpack/issues/14532)

```suggestion
    # required for webpack compatibility with OpenSSL 3 (https://github.com/webpack/webpack/issues/14532)
    export NODE_OPTIONS=--openssl-legacy-provider
```
