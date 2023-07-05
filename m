From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:19:43 +0000
Message-ID: <241741.rc1253710807@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253710807
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      zig build -Drelease-safe -Dcpu=baseline --prefix $out install
> +      runHook postInstall
> +    '' else
> +      installPhase;
> +
> +  meta = {
> +    platforms = meta.platforms or zig.meta.platforms;
> +    maintainers = (meta.maintainers or [ ]) ++ [ ];

this should be good
```suggestion
    platforms = zig.meta.platforms;
```
