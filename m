From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Fri, 14 May 2021 16:28:03 +0000
Message-ID: <122723.c841353204@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-841353204
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada My plan is to override at some point, but I'm able to reproduce this with a clean checkout of your branch at 23.3.4. Because my plan is to override, I need to be able to build it myself. 

Since #122536 has been merged, my `nix build .#erlang` works because it's in the binary cache, but I still can't build it myself when I run `nix build .#erlang --option substitute false`. That should pull in every dependency I need, right?

With regards to disabling hipe, I can't make any sense of it. It's still trying to build hipe and failing.

I did get it to pass by changing another setting, `parallelBuild = false`. If you thought the build ran long before, try it single threaded. It took my laptop 29m18s.

I think the following things are happening:
* Removing `--enable-hipe` doesn't stop hipe from compiling
  * It's possible we'd need to `--disable-hipe` to make that happen 
  * It could also be that it builds whether it's enabled or not, but we could maybe get around that with `--without-hipe`
* `hipe.hrl` is generated from a `hipe.hrl.src` file. The parallel build could be hitting the thing that wants it before it's been generated. 
  * It may be that my laptop, which is a 2019 6-Core i7, has too many parallel builders, and fewer might compensate for this race condition
  * It may have been a coincidence that before introducing that additional `--with-ssl-incl=` flag, it slowed down something earlier in the build which cascaded down to this point.
  * It's worth noting that while the comment in the generic-builder suggests this is a new flag, I can see it documented going back to at least R22, so it can have some effect on earlier versions.

If you run `nix build .#erlang --option substitute false --keep-failed` it'll tell you where the tmp dir is was building to is, but spoiler: it'll be the only one with erlang in the name under `/tmp`. In there you'll see an `env-vars` file. The good news is that it'll get created real fast, so you won't have to wait out the whole build to see it. Can you tell me what yours sets `NIX_BUILD_CORES` to? Mine is set to `12`.

[Erlang Configure Flags for reference](https://github.com/erlang/otp/blob/maint-23/HOWTO/INSTALL.md#configuring-1)
