From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Wed, 05 May 2021 07:08:03 +0000
Message-ID: <121714.c832464198@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-832464198
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on Darwin.

> ```
> make  install-exec-hook
> make[2]: Entering directory '/private/tmp/nix-build-tnat64-0.05.drv-0/source'
> cd /nix/store/yhxvz2pc9md03cbp0d4gsiw1w6psmrcp-tnat64-0.05/lib/tnat64 && \
>  rm -f libtnat64.a && \
>  rm -f libtnat64.la && \
>  rm -f libtnat64.so && \
>  rm -f libtnat64.so.0 && \
>  mv libtnat64.so.0.0.0 libtnat64.so
> mv: cannot stat 'libtnat64.so.0.0.0': No such file or directory
> make[2]: *** [Makefile:1218: install-exec-hook] Error 1
> ```

Please patch [that hook](https://github.com/andrewshadura/tnat64/blob/cfb19ac2e77287768e922244e8c2cb57a812f17e/Makefile.am#L41-L47) to work on Darwin (`libtnat64.0.dylib` is the longest variant I can find in the logs), patch it away altogether or mark the package broken on Darwin.
