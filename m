From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 02 Jan 2023 13:58:27 +0000
Message-ID: <207308.rc1060049205@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1057179005@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1057179005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1060049205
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

Done with the exact code i posted above ✅
