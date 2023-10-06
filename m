From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.2.0 -> 4.3.0
Date: Fri, 06 Oct 2023 16:35:35 +0000
Message-ID: <259398.rc1348960106@nixpkgs.nixlore.dev>
In-Reply-To: <259398.patch.4b36cd01b373@nixpkgs.nixlore.dev>
References: <259398@nixpkgs.nixlore.dev> <259398.patch.4b36cd01b373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259398#discussion_r1348960106
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/dafny/default.nix b/pkgs/applications/science/logic/dafny/default.nix
> @@ -8,28 +8,33 @@
> [...]
> +        writeScript "fake-gradlew-for-dafny" ''
> +          mkdir -p build/libs/
> +          javac $(find -name "*.java" | grep "^./src/main") -d classes
> +          jar cf build/libs/DafnyRuntime-${dafnyRuntimeJarVersion}.jar -C classes dafny
> +        ''} Source/DafnyRuntime/DafnyRuntimeJava/gradlew
> +
> +      # Needed to fix
> +      # "error NETSDK1129: The 'Publish' target is not supported without specifying a target framework. The current project targets multiple frameworks, you must specify the framework for the published application."

non-blocking: this could be linewrapped
