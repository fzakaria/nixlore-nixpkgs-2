From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digitemp: init at 3.7.2
Date: Tue, 23 Mar 2021 09:53:01 +0000
Message-ID: <117151.rc599419595@nixpkgs.nixlore.dev>
In-Reply-To: <117151.rc599142420@nixpkgs.nixlore.dev>
References: <117151@nixpkgs.nixlore.dev> <117151.rc599142420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117151#discussion_r599419595
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/digitemp/default.nix b/pkgs/tools/misc/digitemp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "digitemp";
> +    rev = "v${version}";
> +    sha256 = "19zka5fcdxhhginaspak76l984iqq9v2j6qrwvi5mvca7bcj8f72";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  preBuild = ''

I originally just copied that from the gentoo ebuild... But I think the only reason it was there was the conditional linking against libusb (the part which is broken), and I omitted that adapter interface completely from this derivation... It might be added later, but I think if it gets added later, it should be added as a separate derivation, because it doesn't share compilation artifacts with the other adapter targets. (because of different `CFLAGS` and `LIBS`)
