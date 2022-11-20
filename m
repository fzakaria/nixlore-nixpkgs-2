From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Sun, 20 Nov 2022 22:47:40 +0000
Message-ID: <200977.rc1027367488@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027367488
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  # Tests require an X11 server and yields a cannot open display error. It's
> +  # probably possible to get an X server running in the build but seems hard.
> +  doCheck = false;
> +  checkPhase = ''
> +    make test
> +  '';

While I'd like to enable this, the test triggered by `make test` invokes `dmenu` directly.

[It runs][1]
```bash
seq 1 100 | target/dmenu $(ARGS)
```
This not only requires an X11 server but it also hangs waiting for user input.

I was able to hack together the following `checkPhase` that works locally using `timeout`
```bash
timeout --preserve-status 5s xvfb-run make test
```
however simply hoping that 5 seconds is long enough for xvfb-run to spin up and the test to complete on every machine seems like an awful idea. I'm not sure how to kill the hanging call to `dmenu`, no option seems to allow that and I don't know how to feed in a keypress like `<RETURN>` into the `xvfb-run` context.

So I'm just leaving it disabled and relying on the other manual tests like installing, running the binary, and using it personally on a regular basis (at least for now).

[1]: https://github.com/Shizcow/dmenu-rs/blob/1e53f0805e6edbaf12a19bfbd29a5d59a5581ac0/makefile#L43
