From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Mon, 17 Jan 2022 09:23:01 +0000
Message-ID: <154347.rc785772084@nixpkgs.nixlore.dev>
In-Reply-To: <154347.patch.0242b8a5f3b3@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev> <154347.patch.0242b8a5f3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#discussion_r785772084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -1,102 +1,131 @@
> [...]
> -    sed -i 's/unknown/${version}/g' source/cmake/version.cmake
> -    sed -i 's/0.0/${version}/g' source/cmake/version.cmake
> +    substituteInPlace cmake/Version.cmake \
> +      --replace "unknown" "${version}" \
> +      --replace "0.0" "${version}"
> +  '';
> +
> +  nativeBuildInputs = [ cmake nasm ] ++ lib.optionals (numaSupport) [ numactl ];

```suggestion
  nativeBuildInputs = [ cmake nasm ] ++ lib.optionals numaSupport [ numactl ];
```
