From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 02 Jan 2023 14:12:43 +0000
Message-ID: <207308.rc1060056334@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1060056334
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests.nix b/pkgs/development/tools/build-managers/gradle/tests.nix
> @@ -0,0 +1,35 @@
> +{ runCommand, testers, jdk11, jdk17, stdenv }:
> +{ gradle, gradleWithToolchains ? null }:
> +
> +{
> +  version = testers.testVersion {
> +    package = gradle;
> +  };

`testVersion` checks the output for [`package.version`](https://github.com/NixOS/nixpkgs/blob/3cf3fef37260eb9c9cbf00096c48064f11dc83a9/pkgs/build-support/testers/default.nix#L61), which is Gradle’s version, not the JDK version, right?

Have not attempted run the test yet since it builds JDK, but it seems to me that it should fail…
