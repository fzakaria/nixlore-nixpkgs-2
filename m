From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Tue, 28 Sep 2021 08:55:03 +0000
Message-ID: <139294.rc717367881@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r717367881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm0755 build/kissat "$out/bin/kissat"
> +    install -Dm0644 src/kissat.h "$dev/include/kissat.h"
> +    install -Dm0644 build/libkissat.a "$lib/lib/libkissat.a"
> +    mkdir -p "$out/share/doc/${pname}/"
> +    install -Dm0644 {LICEN?E,README*,VERSION} "$out/share/doc/${pname}/"

```suggestion
    install -dDm0644 {LICEN?E,README*,VERSION} "$out/share/doc/kissat/"
```
