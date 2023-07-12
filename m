From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 13:53:23 +0000
Message-ID: <242397.rc1261217125@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261217125
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +
> +    local zigDefaultBuildFlags="-Drelease-safe -Dcpu=baseline"
> +
> +    zigBuildFlags="$zigDefaultBuildFlags $zigBuildFlags"
> +
> +    echo "zig build flags: $zigBuildFlags ${zigBuildFlagsArray[@]}"
> +
> +    zig build $zigBuildFlags "${zigBuildFlagsArray[@]}"

we should be able to do something like this
```suggestion
    (set -x; zig build $zigBuildFlags "${zigBuildFlagsArray[@]}")
```
