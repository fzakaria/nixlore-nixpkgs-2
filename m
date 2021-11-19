From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 19 Nov 2021 13:51:02 +0000
Message-ID: <119444.rc753205907@nixpkgs.nixlore.dev>
In-Reply-To: <119444.rc750847090@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.rc750847090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r753205907
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/gen.nix b/pkgs/development/tools/build-managers/gradle/gen.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --set JAVA_HOME ${java} \
> +      --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
> +  '';
> +
> +  fixupPhase = if (!stdenv.isLinux) then
> +    ":"
> +  else
> +    let arch = if stdenv.is64bit then "amd64" else "i386";

I think that should be resolved now.
