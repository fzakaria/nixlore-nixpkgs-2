From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 16:16:33 +0000
Message-ID: <220664.rc1133115037@nixpkgs.nixlore.dev>
In-Reply-To: <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.patch.7c64de6fb827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133115037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sparrow3d/default.nix b/pkgs/development/libraries/sparrow3d/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mkdir -p $dev/{include,lib/pkgconfig}
> +    cp sparrow*.h $dev/include
> +    substituteAll ${./sparrow3d.pc.in} $dev/lib/pkgconfig/sparrow3d.pc
> +
> +    # `out` output
> +    mkdir -p $out/lib
> +    cp libsparrow{3d,Net,Sound}.so $out/lib
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib
    cp libsparrow{3d,Net,Sound}.so $out/lib

    mkdir -p $dev/{include,lib/pkgconfig}
    cp sparrow*.h $dev/include
    substituteAll ${./sparrow3d.pc.in} $dev/lib/pkgconfig/sparrow3d.pc

    runHook postInstall
  '';
```
