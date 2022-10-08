From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 04:54:05 +0000
Message-ID: <190105.rc990589736@nixpkgs.nixlore.dev>
In-Reply-To: <190105.rc990559939@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.rc990559939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990589736
X-GitHub-Login: impl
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

These are all actually flags to `jam`, so I'm just going to move them into there. The way I have them split out right now doesn't really make any sense I don't think.
