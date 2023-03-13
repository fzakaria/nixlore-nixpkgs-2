From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Mon, 13 Mar 2023 12:15:57 +0000
Message-ID: <216655.c1466037596@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1466037596
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it. I'll check unstable later as well.

The error output somehow does feel a bit unclear though?
Shouldn't pkgs.hip pull in a working dependency for clangrt?
I didn't check if other packages were missing due to my assumption.

Or is exactly that which was fixed in unstable? Otherwise it's hipblas missing in 22.11 I guess.

Concerning the cmake module path. If you look at my output. It definitely does find `${hip}/lib/cmake/hip/hip-config.cmake`

```
CMake Error at /nix/store/j9vknb7yczshpq4ax2gqmdrjpzylklqi-hip-5.3.1/lib/cmake/hip/hip-config.cmake:328 (message):
  clangrt builtins lib not found
```

So shouldn't it use the module path `${hip}/lib/cmake/hip/` already?
