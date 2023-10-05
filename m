From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 05:01:57 +0000
Message-ID: <242101.rc1346785434@nixpkgs.nixlore.dev>
In-Reply-To: <242101.rc1346780285@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.rc1346780285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346785434
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    cd build;
> +    $CC ../tools/asc2bin.c -O2 -o asc2bin;
> +    cd ..;
> +    mv build/asc2bin ./bin;
> +    chmod 755 ./bin/asc2bin;
> +    install -D -t $out/bin bin/asc2bin
> +
> +    echo -e "#!/bin/sh\n( cat $out/lib/lambdalisp.blc | $out/bin/asc2bin; cat ) | $out/bin/Blc" > lambda-lisp-blc

For this I get:

```
       error: undefined variable 'runtimeShell'

       at /nix/store/crp3cxf23rsp93z2b9pr5hdkn4cn69ql-source/pkgs/development/interpreters/lambda-lisp/default.nix:46:18:

           45|
           46|     echo -e "#!${runtimeShell}\n( cat $out/lib/lambdalisp.blc | $out/bin/asc2bin; cat ) | $out/bin/Blc" > lambda-lisp-blc
             |                  ^
           47|     chmod +x lambda-lisp-blc
```
