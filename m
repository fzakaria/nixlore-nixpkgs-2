From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Fri, 20 Aug 2021 19:48:30 +0000
Message-ID: <134965.rc693183090@nixpkgs.nixlore.dev>
In-Reply-To: <134965.rc693178528@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.rc693178528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r693183090
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # otherwise the tests fail
> +  preConfigure = "mkdir -p build";
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cd build
> +    cmake .. -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_PREFIX_PATH=$out

If I don't overwrite any phase, the tests fail. If I only include `cmake ..` it's outputting this error.
```nix
       > [ 97%] Built target xs-comm
       > [100%] Built target group-iterate
       > Install the project...
       > -- Install configuration: ""
       > CMake Error at cmake_install.cmake:46 (file):
       >   file cannot create directory: /var/empty/local/lib/pkgconfig.  Maybe need
       >   administrative privileges.
       >
       >
       > make: *** [Makefile:159: install] Error 1
```
I'm not sure how to make it work without overwriting the phases.
