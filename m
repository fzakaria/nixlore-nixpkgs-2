From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Fri, 26 Nov 2021 04:01:18 +0000
Message-ID: <142772.rc757216025@nixpkgs.nixlore.dev>
In-Reply-To: <142772.rc735186305@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.rc735186305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r757216025
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://computing.llnl.gov/projects/zfp";
> +    description = "Library for random-access compression of floating-point arrays";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.spease ];
> +    # 64-bit only
> +    # No Linux only because actual libzfp doesn't get generated for some reason
> +    platforms = [ "x86_64-darwin" ];

I get this:

```
-- Installing: /nix/store/x2mfcq6p72zipkwyflh185kb772gm2hl-zfp-0.5.5/lib/cmake/zfp/cfp-targets-release.cmake
CMake Error at src/cmake_install.cmake:65 (file):
  file INSTALL cannot find
  "/nix/store/x2mfcq6p72zipkwyflh185kb772gm2hl-zfp-0.5.5/lib/libzfp.so.0.5.5":
  No such file or directory.
Call Stack (most recent call first):
  cmake_install.cmake:168 (include)
```

and wasn't able to figure out a solution with some trying. Figured it'd be better to push it with it working on darwin than for it to get lost.
