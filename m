From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 04 Oct 2020 17:39:22 +0000
Message-ID: <99516.c703289554@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-703289554
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to this patch. I just don't know if it will be a net win or not.

From a purity standpoint, I prefer the purity filtering. From a practical standpoint though, it if we keep running into corner cases, it is better to forgo it. What we don't know is if we are going to discover corner cases from disabling it because the purity enforcement isn't just about checking, it also actively strips possibly problematic paths from the users environment (IIRC, this was an issue on our CentOS based super computer clusters).

If we do merge this, my suggestion would be to pass through the user's `NIX_ENFORCE_PURITY` rather than unsetting it

```
"$(declare -xp | sed -e '/^[^=]\+="\('"''${NIX_STORE//\//\\/}"'\|[^\/]\)/!d' \
                     -e '/declare -x \(NIX_ENFORCE_PURITY\)/d'))"
```

so, if there are people who require it, or we think it might help them, there will be a way to re-enable it by manual exporting `NIX_ENFORCE_PURITY=1` before running Theano.

Another, possibly better, alternative would be to combine this with clearing the user environment before invoking the compiler

```
#!$(type -P env) -i $(type -P bash)
```

as I expect this may also be sufficient to resolve the bad user's environment issues that the purity checking took care of.

Assuming this last one works, I would suggest merging that into 20.09. It would probably be fine for master too, if people really wanted it, although my slight personal preference would be to find out first where things sit with hydra once staging lands.
