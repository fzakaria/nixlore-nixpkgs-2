From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Tue, 09 Nov 2021 04:01:31 +0000
Message-ID: <145156.rc745271838@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r745271838
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libsndfile
> +  ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.libsndfile ];
> +
> +  patches = [ ./wavefile.py.patch ];
> +
> +  doCheck = false; # many tests failing

if you want, you can use `pytestCheckHook` and pass `disabledTestPaths` if a particular file is problematic
