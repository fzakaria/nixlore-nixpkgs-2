From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Tue, 09 Nov 2021 15:32:31 +0000
Message-ID: <145156.rc745733892@nixpkgs.nixlore.dev>
In-Reply-To: <145156.rc745269659@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.rc745269659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r745733892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    pyaudio
> +    numpy
> +    libsndfile
> +  ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.libsndfile ];

my concern is that this behavior may persist to runtime, and there `LD_LIBRARY_PATH` wont be set
