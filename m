From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: init at unstable-2021-05-11
Date: Tue, 27 Dec 2022 23:01:21 +0000
Message-ID: <207839.rc1057960727@nixpkgs.nixlore.dev>
In-Reply-To: <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
References: <207839@nixpkgs.nixlore.dev> <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207839#discussion_r1057960727
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple convenience library for handling processes in C++11";
> +    homepage = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp";
> +    license = with licenses; [ gpl3Only lgpl3Only ];
> +    maintainers = with maintainers; [ onny ];
> +  };

Fails to build on Darwin CI.
```
       > [ 11%] Building CXX object src/CMakeFiles/process-cpp.dir/core/posix/child_process.cpp.o
       > /tmp/nix-build-process-cpp-unstable-2021-05-11.drv-0/source/src/core/posix/child_process.cpp:33:10: fatal error: 'sys/eventfd.h' file not found
       > #include <sys/eventfd.h>
       >          ^~~~~~~~~~~~~~~
       > 1 error generated.
```
AFAICT this header seems Linux-specific? Seems normally unavailable on Darwin at least.
```suggestion
    platforms = platforms.linux;
  };
```
