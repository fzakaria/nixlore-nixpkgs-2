From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 01 Dec 2022 00:57:40 +0000
Message-ID: <200977.rc1036591501@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1032809563@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1032809563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1036591501
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  preConfigure = ''
> +    sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" config.mk
> +  '';
> +
> +  # Running make test requires an X11 server, so we skip it.
> +  doCheck = false;

I've updated the `checkPhase` to use the following

```bash
timeout 30s xvfb-run make test || if [ "$?" == "124" ]; then true; else false; fi
```

but ... personally, I would prefer no check phase at all.

This test only passes if the 30 seconds is long enough for the test to run. It seemed to work pretty consistently with 5 seconds on my machine, but using a timeout like this seems destined to cause flaky failures somewhere.

The reason I reached for a timeout was because the `make test` hangs on user input, and I don't how to supply any input keys to the program or avoid this hanging test.

For more detail see: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1027367488
