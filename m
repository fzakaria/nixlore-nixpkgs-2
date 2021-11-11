From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Thu, 11 Nov 2021 20:32:54 +0000
Message-ID: <145156.rc747799460@nixpkgs.nixlore.dev>
In-Reply-To: <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.patch.5fd4c742d89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r747799460
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    # OSError: libsndfile.so.1: cannot open shared object file: No such file or directory
> +    (substituteAll {
> +      src = ./libsndfile.py.patch;
> +      libsndfile = "${lib.getLib libsndfile}/lib/libsndfile${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    })
> +  ];
> +
> +  doCheck = false; # all test files (test/wavefileTest.py) are failing

Since you're disabling tests can you at least add a `pythonImportsCheck` to have some confidence that everything is working fine?
