From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glsl-language-server: init at 0.3.7
Date: Thu, 07 Apr 2022 13:37:07 +0000
Message-ID: <166796.c1091749751@nixpkgs.nixlore.dev>
In-Reply-To: <166796@nixpkgs.nixlore.dev>
References: <166796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166796#issuecomment-1091749751
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to update the has after removing `fetchFromSubmodules = true;` and now I noticed that the build fails with:
```
error: error: builder for '/nix/store/s405w3g4b82r85fc9yfp1i6774xiabfc-glsl-language-server-0.3.7.drv' failed with exit code 1;
last 10 log lines:
>   The source directory
>
>     /build/source/externals/json
>
>   does not contain a CMakeLists.txt file.
>
>
> -- Configuring incomplete, errors occurred!
> See also "/build/source/build/CMakeFiles/CMakeOutput.log".
> See also "/build/source/build/CMakeFiles/CMakeError.log".
For full logs, run 'nix log /nix/store/s405w3g4b82r85fc9yfp1i6774xiabfc-glsl-language-server-0.3.7.drv'.
```

I'm not yet sure why this happens. I guess this means it was still using the submodule `externals/` somehow.
