From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 26 Dec 2022 10:21:52 +0000
Message-ID: <207308.rc1057179005@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1057179005
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -23,104 +23,125 @@ rec {
> [...]
> +              gradleWithToolchains =
> +                let
> +                  toolchains = [ jdk11 jdk17 ];
> +                in
> +                  if !runToolchainTest then null
> +                  else if javaToolchains == toolchains then gradle # Avoids infinite recursion
> +                  else builder (args // { javaToolchains = [ jdk11 jdk17 ]; });
> +            };

Would `lib.optionalAttrs` work here instead of the `null` checking?

```suggestion
            passthru.tests = lib.optionalAttrs ((callPackage ./tests.nix { }) {
              inherit gradle;
              gradleWithToolchains =
                let
                  toolchains = [ jdk11 jdk17 ];
                in
                  if javaToolchains == toolchains then gradle # Avoids infinite recursion
                  else builder (args // { javaToolchains = [ jdk11 jdk17 ]; });
            });
```
