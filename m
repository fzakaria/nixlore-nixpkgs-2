From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httplib2: 0.18.0 -> 0.19.0
Date: Sat, 13 Feb 2021 20:57:46 +0000
Message-ID: <113022.rc575713132@nixpkgs.nixlore.dev>
In-Reply-To: <113022.patch.f3e2aecd32a0@nixpkgs.nixlore.dev>
References: <113022@nixpkgs.nixlore.dev> <113022.patch.f3e2aecd32a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113022#discussion_r575713132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -1,21 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "04y2bc2yv3q84llxnafqrciqxjqpxbrd8glbnvvr16c20fwc3r4q";
>    };
>  
> -  # Needs setting up
> -  doCheck = false;
> +  postPatch = ''
> +    sed -i "/--cov/d" setup.cfg

Should we generally remove pytset-cov or is this a special case here?
