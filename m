From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwuzla: init at unstable-2021-07-01
Date: Tue, 20 Jul 2021 11:55:18 +0000
Message-ID: <130663.rc673054255@nixpkgs.nixlore.dev>
In-Reply-To: <130663.patch.0708fe494be2@nixpkgs.nixlore.dev>
References: <130663@nixpkgs.nixlore.dev> <130663.patch.0708fe494be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130663#discussion_r673054255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -11,14 +11,28 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook preInstall
> +
>      install -Dm0755 build/cadical "$out/bin/cadical"
>      install -Dm0755 build/mobical "$out/bin/mobical"
> +    install -Dm0644 src/ccadical.h "$dev/include/ccadical.h"
> +    install -Dm0644 build/libcadical.a "$lib/lib/libcadical.a"
>      mkdir -p "$out/share/doc/${pname}-${version}/"
>      install -Dm0755 {LICEN?E,README*,VERSION} "$out/share/doc/${pname}-${version}/"

```suggestion
    mkdir -p "$out/share/doc/${pname}/"
    install -Dm0755 {LICEN?E,README*,VERSION} "$out/share/doc/${pname}/"
```
