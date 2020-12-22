From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Tue, 22 Dec 2020 18:43:57 +0000
Message-ID: <107286.c749713332@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-749713332
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bash: direnv: command not found

That's weird and seems unrelated to me - you just spawn a `nix-shell` so perhaps your Bash rc files have a `direnv` initialization command in them while you don't use `direnv` anymore?

> I tried
> 
> ```
> cd /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial/
> make
> ```
> 
> but got
> 
> ```
> [nix-shell:/nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial]$ make
> make
> /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_analytic.c
> error: unable to open output file 'ark_analytic.o': 'Permission denied'
> ```

That makes sense - you can't run commands that create files in directories in `/nix/store`. Maybe try:

```
cp -r /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial sundials-C_serial-example
cd sundials-C_serial-example
make
```
