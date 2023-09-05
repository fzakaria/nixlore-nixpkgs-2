From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add flag to correctly install CMake files
Date: Tue, 05 Sep 2023 02:04:23 +0000
Message-ID: <247963.rc1315289841@nixpkgs.nixlore.dev>
In-Reply-To: <247963.patch.d397339905d9@nixpkgs.nixlore.dev>
References: <247963@nixpkgs.nixlore.dev> <247963.patch.d397339905d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247963#discussion_r1315289841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -64,6 +62,7 @@ stdenv.mkDerivation rec {
>      (lib.mesonEnable "graphite" withGraphite2)
>      (lib.mesonEnable "icu" withIcu)
>      (lib.mesonEnable "introspection" withIntrospection)
> +    "-Dcmakepackagedir=${placeholder "dev"}/lib/cmake"

```suggestion
    (lib.mesonOption "cmakepackagedir" "${placeholder "dev"}/lib/cmake")
```
