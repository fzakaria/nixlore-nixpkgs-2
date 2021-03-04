From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 11:45:40 +0000
Message-ID: <115051.rc587402297@nixpkgs.nixlore.dev>
In-Reply-To: <115051.patch.a3bea2debd0d@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev> <115051.patch.a3bea2debd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#discussion_r587402297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cconv/default.nix b/pkgs/tools/text/cconv/default.nix
> @@ -1,21 +1,22 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/xiaoyjy/cconv/archive/v${version}.tar.gz";
>      sha256 = "82f46a94829f5a8157d6f686e302ff5710108931973e133d6e19593061b81d84";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ libiconv ];

Is this only required for darwin?
