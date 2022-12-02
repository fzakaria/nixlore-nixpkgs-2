From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: rewrite to build native image instead of downloading
Date: Fri, 02 Dec 2022 19:17:49 +0000
Message-ID: <203844.c1335700994@nixpkgs.nixlore.dev>
In-Reply-To: <203844@nixpkgs.nixlore.dev>
References: <203844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203844#issuecomment-1335700994
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: Not a bad idea but this might be tricky. 

The problem is that you will need to port most of the options to not have issues at runtime. The `--enable-url-protocols=https` and co are relatively easy. But these ones will require fetching the associated [files](https://github.com/scalacenter/bloop/tree/cd0b4b94e1c5430c56ce0658a78add4772a434e1/bloopgun/src/main/graal).
```
      s"-H:ReflectionConfigurationFiles=$reflectionFile",
      s"-J-Djava.security.properties=$securityOverridesFile",
      s"-Djava.security.properties=$securityOverridesFile",
```

It might be easier to either reproduce what bloop is [using in CI](https://github.com/scalacenter/bloop/blob/cd0b4b94e1c5430c56ce0658a78add4772a434e1/.github/workflows/ci.yml#L166-L173) (so let SBT do it's magic) or maybe try to use [coursier](https://get-coursier.io/docs/cli-bootstrap#graalvm-native-image) (not sure if it will pick up the options though) instead of using buildGraalvmNativeImage. In both case, you will have a clash between nix and sbt/coursiers idioms since you will require an internet access during build so you need to use the hash of the output instead of the input (and kinda hope the build is fully deterministic :sweat_smile: ).

The problem with trying to repackage bloop's native image using only nix is that updates become non-trivial. A change in a native-image option can yield in a undetected runtime error (since it will build without much issues).
