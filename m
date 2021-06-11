From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Fri, 11 Jun 2021 00:41:17 +0000
Message-ID: <126248.c859178299@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859178299
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao talked about this for a while on Matrix, and (correct me if I am mistaken) we agreed to close it.

One one hand, it is a shame that make-wrapper causes the `argv[0]` provided by the client to be lost, because of the way Unix shebangs work. We could fix that by having make-wrapper produce a bonafied executable that does what the shell script would do, but that is a lot of work.

On the other hand, this PR wasn't about the above issue, but trying to provide an out-of-band way to get make-wrapper-set `argv[0]` to a nix-specific script. But I'd argue that is a bit of a layer violation. `make-wrapper` is supposed to work with arbitrary scripts, and if there is a nix-specific script intending to be wrapped with `make-wrapper`, well, why is it trying to use `argv[0]` anyways if we know that doesn't work! Rather than try to get it a `make-wrapper`-set `argv[0]` out of band, we ought to just pass that information in some other script-specific way, like a regular argument the wrapper script appends. This requires no change to make-wrapper.
