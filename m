From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sat, 26 Jun 2021 16:05:17 +0000
Message-ID: <128204.rc659184410@nixpkgs.nixlore.dev>
In-Reply-To: <128204.patch.9fdc5e10eea0@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev> <128204.patch.9fdc5e10eea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#discussion_r659184410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -53,6 +51,10 @@ in stdenv.mkDerivation {
>      sed -i '/PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
>      echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
>      patch --verbose config/_heap2exec ${./heap2exec.diff}
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # Locate standard headers like <unistd.h>
> +    substituteInPlace base/runtime/config/gen-posix-names.sh \
> +      --replace "\$SDK_PATH/usr" "${pkgs.darwin.Libsystem}"

```suggestion
      --replace "\$SDK_PATH/usr" "${Libsystem}"
```

please inherit Libsystem from callPackages with ``inherit (darwin) Libsystem.
