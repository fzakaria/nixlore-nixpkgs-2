From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: 22.1.0 -> 22.2.0
Date: Wed, 27 Jul 2022 11:44:45 +0000
Message-ID: <183088.c1196621544@nixpkgs.nixlore.dev>
In-Reply-To: <183088@nixpkgs.nixlore.dev>
References: <183088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183088#issuecomment-1196621544
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, let's wait for a new babashka release, probably will be a short wait XD If I'm not mistaken, we are building babashka with graalvm 17, should we change to 11, since it's the version used in the babashka build script?

I don't think so. In all packages:

```nix
  buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image {
    graalvm = graalvm11-ce;
  };
```

And `babashka` doesn't override it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/clojure/babashka.nix
