From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Wed, 22 Mar 2023 20:28:13 +0000
Message-ID: <222580.rc1145373866@nixpkgs.nixlore.dev>
In-Reply-To: <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.patch.b3d14d0cb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1145373866
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [zig];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME="$TMPDIR"
> +    zig build -Drelease-safe

```suggestion
    zig build -Drelease-safe -Dcpu=baseline
```

Needs baseline to maintain compatibility.
