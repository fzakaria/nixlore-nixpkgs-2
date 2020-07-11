From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Sat, 11 Jul 2020 12:03:16 +0000
Message-ID: <91758.c657053673@nixpkgs.nixlore.dev>
In-Reply-To: <91758@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#issuecomment-657053673
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tomahna here are the logs of a build on Darwin:

```
Downloading https://repo1.maven.org/maven2/ch/epfl/scala/bloopgun_2.12/1.4.3/bloopgun_2.12-1.4.3.pom
Downloaded https://repo1.maven.org/maven2/ch/epfl/scala/bloopgun_2.12/1.4.3/bloopgun_2.12-1.4.3.pom
Downloading https://github.com/scalacenter/bloop/releases/download/v1.4.3/bloop-x86_64-apple-darwin
Still downloading:
https://github.com/scalacenter/bloop/releases/download/v1.4.3/bloop-x86_64-apple-darwin (73.60 %, 28741767 / 39049932)

Downloaded https://github.com/scalacenter/bloop/releases/download/v1.4.3/bloop-x86_64-apple-darwin
Wrote bloop
Warning: /nix/store/f1yca88p3swljsai9rhprhz88v7jcgbw-bloop-coursier-1.4.3 is not in your PATH
To fix that, add the following line to ~/.bashrc

export PATH="$PATH:/nix/store/f1yca88p3swljsai9rhprhz88v7jcgbw-bloop-coursier-1.4.3"
hash mismatch in fixed-output derivation '/nix/store/85sfggf1iynf2ig927gg2940bzx5zfsx-bloop-coursier-1.4.3':
  wanted: sha256:1ncl34f39mvk0zb5jl1l77cwjdg3xfnhjxbzz11pdfqw0d7wqywj
  got:    sha256:06c885w088yvh8l1r1jbrz0549gx2xvc8xr6rlxy6y27jk5655p2
note: keeping build directory '/private/var/folders/v5/83p3n3f546nc81syhhrfs9mr0000gn/T/nix-build-bloop-coursier-1.4.3.drv-0'
cannot build derivation '/nix/store/g37csdll1dw7fghlddc47c57vind95hj-bloop-1.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g37csdll1dw7fghlddc47c57vind95hj-bloop-1.4.3.drv' failed
```

If you use 06c885w088yvh8l1r1jbrz0549gx2xvc8xr6rlxy6y27jk5655p2 as sha256 code for the darwin binary, it works well:

```
bloop v1.4.3

Using Scala v2.12.8 and Zinc v1.3.0-M4+45-d4354be3
Running on Java JDK v11.0.1 (/nix/store/sm4xb0ggmxy6sn5ahbkmrm53v8hv4lj6-zulu11.2.3-jdk11.0.1)
  -> Supports debugging user code, Java Debug Interface (JDI) is available.
Maintained by the Scala Center (Jorge Vicente Cantero, Martin Duhem)
```
