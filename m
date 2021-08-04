From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosage: 2018.04.08 -> 2.17
Date: Wed, 04 Aug 2021 20:51:21 +0000
Message-ID: <132535.rc682950626@nixpkgs.nixlore.dev>
In-Reply-To: <132535.rc682942881@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev> <132535.rc682942881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535#discussion_r682950626
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
> @@ -1,28 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0vmxgn9wd3j80hp4gr5iq06jrl4gryz5zgfdd2ah30d12sfcfig0";
>    };
> -  checkInputs = with python3Packages; [ pytest responses ];
> -  propagatedBuildInputs = with python3Packages; [ colorama lxml requests pbr setuptools ];
>  
> -  disabled = python3Packages.pythonOlder "3.3";
> +  checkInputs = with python3Packages; [ pytestCheckHook ];

Hmm, a nix-shell worked for me, I guess because of impurity.
How did you figure setuptools-scm is the missing dependency? A --pure nix-build errors on 'xdist' for me.
