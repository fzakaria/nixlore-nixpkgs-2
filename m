From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Mon, 07 Jun 2021 17:03:30 +0000
Message-ID: <125934.rc646783755@nixpkgs.nixlore.dev>
In-Reply-To: <125934.rc646216707@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev> <125934.rc646216707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#discussion_r646783755
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
> @@ -0,0 +1,206 @@
> [...]
> +        src = beamPackages.fetchHex {
> +          pkg = "${name}";
> +          version = "${version}";
> +          sha256 = "0fnx2pm1n2m0zs2skivv43s42hrgpq9i143p9mngw9f3swjqpxvx";
> +        };
> +
> +        patchPhase = ''
> +          echo '{plugins, [ { pc, { git, "git://github.com/blt/port_compiler.git", {tag, "v${beamPackages.pc.version}"}}} ]}.' >> rebar.config

It looks like this library is intended to be used with `rebar`, not `rebar3`, so I think injecting this here is a reasonable thing to do in order to get it to build properly with rebar3. However it is not necessary to specify a version, `{plugins, [pc]}` should do -- `rebar3WithPlugins` will not try to fetch it from `hex.pm`
