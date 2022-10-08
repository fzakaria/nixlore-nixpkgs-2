From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 00:20:00 +0000
Message-ID: <190105.rc990559939@nixpkgs.nixlore.dev>
In-Reply-To: <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990559939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> +    ++ lib.optionals
> +      (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "11.0.0"))
> +      [ "-include" "limits" "-include" "thread" ];
> +  MALLOC_OVERRIDE = "no";
> +  SSLINCDIR = "${lib.getDev opensslStatic}/include";
> +  SSLLIBDIR = "${lib.getLib opensslStatic}/lib";
> +  MACOSX_SDK = lib.optionalString stdenv.isDarwin "${emptyDirectory}";
> +  "LIBC++DIR" = lib.optionalString stdenv.isDarwin "${libcxxUnified}/lib";

Those should be exportet in some prePhase like preBuild
