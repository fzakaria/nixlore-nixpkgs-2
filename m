From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Thu, 17 Aug 2023 23:25:14 +0000
Message-ID: <248437.rc1297842281@nixpkgs.nixlore.dev>
In-Reply-To: <248437.rc1295303401@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev> <248437.rc1295303401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#discussion_r1297842281
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://codeberg.org/librecast/lcrq/src/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Librecast RaptorQ library.";
> +    homepage = "https://librecast.net/lcrq.html";
> +    license = [ lib.licenses.gpl2 lib.licenses.gpl3 ];
> +    maintainers = with lib.maintainers; [ albertchae aynish DMills27 jasonodoom jleightcap ];
> +    platforms = lib.platforms.gnu;

With this patch, the error moves later in the linker:

```
error: builder for '/nix/store/dkqhsk2nr00n7dkxz18d7djz6lnlqlff-lcrq.drv' failed with exit code 2;
       last 10 log lines:
       >       _rq_oti_T in lcrq.o
       >   "_htobe32", referenced from:
       >       _rq_oti in lcrq.o
       >   "_htobe64", referenced from:
       >       _rq_oti in lcrq.o
       > ld: symbol(s) not found for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [Makefile:29: liblcrq.so] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-lcrq.drv-0/source/src'
       > make: *** [Makefile:41: src] Error 2
       For full logs, run 'nix log /nix/store/dkqhsk2nr00n7dkxz18d7djz6lnlqlff-lcrq.drv'.
```

We're punting on Darwin support for the moment, contacted upstream (we're not even sure if support is even intended!): https://todo.sr.ht/~librecast/lcrq/8

Thanks for the suggestion 🙂
