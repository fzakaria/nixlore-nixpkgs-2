From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Thu, 18 May 2023 13:56:58 +0000
Message-ID: <232557.rc1197863474@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1197561001@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1197561001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1197863474
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari-python/default.nix b/pkgs/development/python-modules/hikari-python/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # Hikari wants a Git commit hash.
> +    export SHA=$(${git}/bin/git log -n 1 --pretty=format:"%H")
> +    substituteInPlace hikari/_about.py --replace "__git_sha1__.* = (.*)" $SHA
> +
> +    echo "" > requirements.txt

Version constraints were acting oddly with Nixpkgs.
