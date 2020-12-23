From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Wed, 23 Dec 2020 09:56:58 +0000
Message-ID: <107286.c750060527@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-750060527
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > bash: direnv: command not found
> 
> That's weird and seems unrelated to me - you just spawn a `nix-shell` so perhaps your Bash rc files have a `direnv` initialization command in them while you don't use `direnv` anymore?

Yes probably something I missed when upgrading to Big Sur

> > I tried
> > ```
> > cd /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial/
> > make
> > ```
> > 
> > 
> > but got
> > ```
> > [nix-shell:/nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial]$ make
> > make
> > /nix/store/511qa169fbxj18b3k2bjwxffqzxw0fag-clang-wrapper-7.1.0/bin/clang -O3 -DNDEBUG -O3 -DNDEBUG -I/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/include -I/nix/store/9qgpqsikqlg89w9i1hxsmv96rf7475gq-suitesparse-5.8.1-dev/include -c ark_analytic.c
> > error: unable to open output file 'ark_analytic.o': 'Permission denied'
> > ```
> 
> That makes sense - you can't run commands that create files in directories in `/nix/store`. Maybe try:
> 
> ```
> cp -r /nix/store/yxvhx5hm0jhcjpsmdj706kwywicaiwlf-sundials-5.6.1-examples/share/examples/arkode/C_serial sundials-C_serial-example
> cd sundials-C_serial-example
> make
> ```

Ok the examples build but I get segfaults - I am guessing the linker is picking up some incompatible versions of the libs - I continue to investigate.
