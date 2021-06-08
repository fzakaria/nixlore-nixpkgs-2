From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Tue, 08 Jun 2021 09:20:36 +0000
Message-ID: <125934.rc647271025@nixpkgs.nixlore.dev>
In-Reply-To: <125934.rc646216707@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev> <125934.rc646216707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#discussion_r647271025
X-GitHub-Login: ghost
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

Thanks for the hint, will implement
