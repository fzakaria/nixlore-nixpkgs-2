From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 00:18:59 +0000
Message-ID: <190105.rc990559768@nixpkgs.nixlore.dev>
In-Reply-To: <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990559768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  jamFlags = [ "-sEXEC=bin.unix" ]
> +    ++ lib.optionals stdenv.cc.isClang [ "-sOSCOMP=clang" "-sCLANGVER=${stdenv.cc.cc.version}" ]
> +    ++ lib.optionals stdenv.cc.isGNU [ "-sOSCOMP=gcc" "-sGCCVER=${stdenv.cc.cc.version}" ]
> +    ++ lib.optionals stdenv.isLinux [ "-sOSVER=26" ]
> +    ++ lib.optionals stdenv.isDarwin [ "-sOSVER=1013" ];
> +
> +  outputs = [ "bin" "dev" "out" ];

```suggestion
  outputs = [ "out" "bin" "dev" ];
```
otherwise leftover files end up in bin
