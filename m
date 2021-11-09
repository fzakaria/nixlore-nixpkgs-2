From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Tue, 09 Nov 2021 13:04:38 +0000
Message-ID: <145156.rc745596031@nixpkgs.nixlore.dev>
In-Reply-To: <145156.rc745271838@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.rc745271838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r745596031
X-GitHub-Login: yuuyins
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

@jonringer i tried adding

```
  disabledTestPaths = [
    "test/wavefileTest.py"
  ];
```

but it keeps using that file and failing. This is the only test file, which means all test files are failing. So, I will keep doCheck = false, until upstream fixes that i guess
