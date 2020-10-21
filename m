From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bazel_git and protobuf-java packages
Date: Wed, 21 Oct 2020 23:07:11 +0000
Message-ID: <101292.rc509785638@nixpkgs.nixlore.dev>
In-Reply-To: <101292.patch.ffa7b57ca4a0@nixpkgs.nixlore.dev>
References: <101292@nixpkgs.nixlore.dev> <101292.patch.ffa7b57ca4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101292#discussion_r509785638
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/java-v3.nix b/pkgs/development/libraries/protobuf/java-v3.nix
> @@ -0,0 +1,74 @@
> [...]
> +    substituteInPlace src/google/protobuf/testing/googletest.cc \
> +      --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
> +  '';
> +
> +  buildPhase = ''
> +    cd java
> +    mkdir $TMPDIR/.m2
> +    mvn -Dmaven.repo.local=$TMPDIR/.m2 -DskipTests -Dprotoc2=${protobuf}/bin/protoc package -pl core,util,lite

looks like this one fails in sandbox, need to somehow put maven dependencies in
