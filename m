From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.39.0
Date: Fri, 09 Apr 2021 19:52:51 +0000
Message-ID: <115253.rc610871973@nixpkgs.nixlore.dev>
In-Reply-To: <115253.rc588911028@nixpkgs.nixlore.dev>
References: <115253@nixpkgs.nixlore.dev> <115253.rc588911028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115253#discussion_r610871973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/fix-libstdcpp-path.patch b/pkgs/development/compilers/ponyc/fix-libstdcpp-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/libponyc/CMakeLists.txt
> ++++ b/src/libponyc/CMakeLists.txt
> +@@ -136,7 +136,7 @@ elseif(${CMAKE_HOST_SYSTEM_NAME} MATCHES "DragonFly")
> + else()
> +     # add a rule to generate the standalone library if needed
> +     add_custom_command(OUTPUT libponyc-standalone.a
> +-        COMMAND cp `find /usr/lib/ -name 'libstdc++.a' -print -quit` libstdcpp.a
> ++        COMMAND cp `${CMAKE_CXX_COMPILER} --print-file-name='libstdc++.a'` libstdcpp.a

> Doesn't feel

It keeps nixpkgs clean from extra files. If all changes would use patches the repo would be gigantic and we would get more issues with github and git than we already have.

> that gives context

If context is required also add a comment but usually it is pretty clear why something is patched.
