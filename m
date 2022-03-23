From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator: 1.5.15 -> 1.6.7
Date: Wed, 23 Mar 2022 12:26:33 +0000
Message-ID: <160628.rc833199750@nixpkgs.nixlore.dev>
In-Reply-To: <160628.rc832901618@nixpkgs.nixlore.dev>
References: <160628@nixpkgs.nixlore.dev> <160628.rc832901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160628#discussion_r833199750
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/jffi/default.nix b/pkgs/development/libraries/java/jffi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ jdk ant texinfo pkg-config ];
> +  buildInputs = [ libffi ] ;
> +
> +  buildPhase = ''
> +    # The pkg-config script in the build.xml doesn't work propery
> +    # set the lib path manually to work around this.
> +    export LIBFFI_LIBS="${libffi}/lib/libffi.so"

@SuperSandro2000 The error I get when not setting this is:

```
 last 10 log lines:
              >     [javac] warning: [options] bootstrap class path not set in conjunction with -source 8
              >     [javac] 1 warning
              >
              > -build-native-library:
              >      [exec] make: *** No rule to make target '-L/nix/store/20ix3np9v02ph8fwb2v41r5mzlfg8f73-libffi-3.4.2/lib/../lib64', needed by '/build/source/build/jni/libjffi-1.2.so'.  Stop.
              >
              > BUILD FAILED
              > /build/source/build.xml:372: exec returned: 2

```

So I'm not sure if the `libffi.pc` file is wrong or if `jffi` uses it in an incompatible way.
