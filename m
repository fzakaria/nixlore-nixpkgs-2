From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Thu, 05 Jan 2023 10:06:16 +0000
Message-ID: <189582.c1372015305@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1372015305
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the current iteration, I don't see any evidence that the `preCheck` patch is actually working. I don't see anything in the build log after the `cp` that moves the generated `justenoughlibtexpdf.so` out of the submodule where it is built into the root build dir where it is used for the self check, and later when it is used that indicates the patch actually happened. It might of course be silent or logged elsewhere, but the error also suggests it did not get patched:

```
  Referenced from: '/private/tmp/nix-build-sile-0.14.7.drv-0/sile-0.14.7/justenoughlibtexpdf.so'
  Reason: tried: '/nix/store/27h2pamq1gzrdmq54r7n21flk9h4fjj8-sile-0.14.7/lib/libtexpdf.0.dylib' (no such file), '/usr/local/lib/libtexpdf.0.dylib' (no such file), '/usr/lib/libtexpdf.0.dylib' (no such file)
  ```
