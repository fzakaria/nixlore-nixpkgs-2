From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 02 Jan 2023 15:25:18 +0000
Message-ID: <207308.rc1060092884@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1060056334@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1060056334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1060092884
X-GitHub-Login: utybo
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

Yes, it's the other test below that one that checks the JDK versions when using toolchains. iirc i implemented this test because it's something the nixpkgs 
manual recommends as a trivial "can this thing even run" test.
