From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsync: init at unstable-2022-05-08
Date: Tue, 27 Dec 2022 05:43:15 +0000
Message-ID: <206395.rc1057453165@nixpkgs.nixlore.dev>
In-Reply-To: <206395.patch.c86691332715@nixpkgs.nixlore.dev>
References: <206395@nixpkgs.nixlore.dev> <206395.patch.c86691332715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206395#discussion_r1057453165
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/openrsync/default.nix b/pkgs/applications/networking/sync/openrsync/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://www.openrsync.org/";
> +    description = "BSD-licensed implementation of rsync";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ fgaz ];
> +    # https://github.com/kristapsdz/openrsync#portability
> +    # https://github.com/kristapsdz/oconfigure#readme
> +    platforms = with platforms; linux ++ freebsd ++ netbsd ++ openbsd;

The utimensat issue is x86_64-darwin only since the SDK was too old. We can also test if `darwin.apple_sdk_11_0.callPackage` helps.

```suggestion
    platforms = platforms.unix;
    broken = stdenv.isDarwin && stdenv.isx86_64;
```
