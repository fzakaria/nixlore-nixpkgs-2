From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcimem: init at unstable-2018-08-29
Date: Mon, 04 Jan 2021 03:40:07 +0000
Message-ID: <108267.rc551104569@nixpkgs.nixlore.dev>
In-Reply-To: <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
References: <108267@nixpkgs.nixlore.dev> <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108267#discussion_r551104569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcimem/default.nix b/pkgs/os-specific/linux/pcimem/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  outputs = [ "out" "doc" ];
> +
> +  makeFlags = [ "CFLAGS=-Wno-maybe-uninitialized" ];
> +
> +  installPhase = ''
> +    install -D pcimem "$out/bin/pcimem"
> +    install -D README "$out/doc/README"

I think this should be $doc.
