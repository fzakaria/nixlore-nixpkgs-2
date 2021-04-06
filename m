From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: Add 7-rc-2, leave latest pointing at 6.8
Date: Tue, 06 Apr 2021 08:07:00 +0000
Message-ID: <117462.rc607625511@nixpkgs.nixlore.dev>
In-Reply-To: <117462.patch.08f25fd4b081@nixpkgs.nixlore.dev>
References: <117462@nixpkgs.nixlore.dev> <117462.patch.08f25fd4b081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117462#discussion_r607625511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -1,6 +1,15 @@
> [...]
> +    src = fetchurl {
> +      inherit sha256;
> +      url = "https://services.gradle.org/distributions/${name}-bin.zip";
> +    };
> +  };
> +in rec {
>    gradleGen = {name, src, nativeVersion} : stdenv.mkDerivation {
>      inherit name src nativeVersion;

This could be converted to pname + version in another PR.
