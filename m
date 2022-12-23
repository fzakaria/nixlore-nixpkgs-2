From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 23 Dec 2022 00:18:41 +0000
Message-ID: <205376.rc1055946326@nixpkgs.nixlore.dev>
In-Reply-To: <205376.rc1055862718@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.rc1055862718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1055946326
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ glibc ] ++ lib.optional static [ glibc.static ];
> +
> +  # Due to recent unsolvable administrative domain problems with linux-ax25.org,
> +  # the new domain is linux-ax25.in-berlin.de
> +  src = fetchTarball {
> +    url = "https://linux-ax25.in-berlin.de/pub/ax25-lib/libax25-${version}.tar.gz";
> +    sha256 = "1xnxab6n8w8b00dmg5idb6xwqs3llqsl0wv6s3xkf72pn1p1f7k5";
> +  };

Assuming the tarball is static -- which, in this case, I'd say it is (unless it somehow is dynamically generated, but the URL doesn't make me think it would be) -- I think `fetchurl` would be the better choice here.
