From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 19:01:10 +0000
Message-ID: <241741.rc1253511455@nixpkgs.nixlore.dev>
In-Reply-To: <241741.r1515136439@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.r1515136439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253511455
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      zig build --prefix $out install
> +      runHook postInstall
> +    '' else
> +      installPhase;
> +
> +  meta = meta // {
> +    platforms = meta.platforms or zig.meta.platforms;
> +    maintainers = (meta.maintainers or [ ]) ++ [ lib.maintainers.iogamaster ];

not sure if it makes sense to add yourself too all packages using buildZigPackage
