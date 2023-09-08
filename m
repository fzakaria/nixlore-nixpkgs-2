From: "krzaczek" <krzaczek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.phalcon: init at 5.3.0
Date: Fri, 08 Sep 2023 16:41:17 +0000
Message-ID: <254026.rc1320102004@nixpkgs.nixlore.dev>
In-Reply-To: <254026.rc1319953053@nixpkgs.nixlore.dev>
References: <254026@nixpkgs.nixlore.dev> <254026.rc1319953053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254026#discussion_r1320102004
X-GitHub-Login: krzaczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  internalDeps = [ php.extensions.session php.extensions.pdo ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ pcre2 ];
> +
> +  sourceRoot = "${src.name}/build/phalcon";

If I remove the line then build fails with:

```
installing
post-installation fixup
checking for references to /private/tmp/nix-build-php-session-8.2.10.drv-0/ in /nix/store/iqciq9sabfxdwfrabcnz61cp8vw8l3km-php-session-8.2.10...
patching script interpreter paths in /nix/store/iqciq9sabfxdwfrabcnz61cp8vw8l3km-php-session-8.2.10
stripping (with command strip and flags -S) in  /nix/store/iqciq9sabfxdwfrabcnz61cp8vw8l3km-php-session-8.2.10/lib
checking for references to /private/tmp/nix-build-php-session-8.2.10.drv-0/ in /nix/store/1sr02hg7k3qvhpqxadm98xzv238nfli9-php-session-8.2.10-dev...
patching script interpreter paths in /nix/store/1sr02hg7k3qvhpqxadm98xzv238nfli9-php-session-8.2.10-dev
building '/nix/store/5xhpsnpb22qkpb31wcgqrv5rnq83qsb5-php-phalcon-5.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/ihbmfqp0mzlharzfqq80zyn6w8wxaczd-source
source root is source
patching sources
autoreconfPhase
Cannot find config.m4. 
Make sure that you run '/nix/store/x3m43wlll7fqyi84gdzsfd08i3rrxpcn-php-8.2.10-dev/bin/phpize' in the top level source directory of the module

error: builder for '/nix/store/5xhpsnpb22qkpb31wcgqrv5rnq83qsb5-php-phalcon-5.3.0.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ihbmfqp0mzlharzfqq80zyn6w8wxaczd-source
       > source root is source
       > patching sources
       > autoreconfPhase
       > Cannot find config.m4.
       > Make sure that you run '/nix/store/x3m43wlll7fqyi84gdzsfd08i3rrxpcn-php-8.2.10-dev/bin/phpize' in the top level source directory of the module
       >
       For full logs, run 'nix-store -l /nix/store/5xhpsnpb22qkpb31wcgqrv5rnq83qsb5-php-phalcon-5.3.0.drv'.
```
