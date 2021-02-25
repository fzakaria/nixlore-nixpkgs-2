From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Thu, 25 Feb 2021 11:11:33 +0000
Message-ID: <114283.rc582747332@nixpkgs.nixlore.dev>
In-Reply-To: <114283.patch.113e2761b787@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev> <114283.patch.113e2761b787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#discussion_r582747332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix b/pkgs/tools/networking/zs-apc-spdu-ctl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "Xbv/DyoKEjdJ/a5jk/K+MZpMgdZTQmVwHAwDIWcbdMo=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ fping libowlevelzs net-snmp ];
> +
> +  postPatch = ''
> +    sed -i -e "s#/usr/sbin/fping#${lib.makeBinPath [fping]}/fping#g" src/confent.cxx

Please use substituteInPlace.
