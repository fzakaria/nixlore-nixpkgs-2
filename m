From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 26 Dec 2022 11:24:53 +0000
Message-ID: <207308.rc1057199904@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1057179005@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1057179005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1057199904
X-GitHub-Login: utybo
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

How about something like this:

```nix
passthru.tests = (callPackage ./tests.nix { }) { inherit gradle; } //
  lib.optionalAttrs runToolchainTest {
    gradleWithToolchains =
      let
        toolchains = [ jdk11 jdk17 ];
      in
      if javaToolchains == toolchains then gradle # Avoids infinite recursion
      else builder (args // { javaToolchains = toolchains; });
  };
```

(i haven't tested it but it should work)
