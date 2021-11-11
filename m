From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wavefile: init at 1.5
Date: Thu, 11 Nov 2021 04:20:33 +0000
Message-ID: <145156.rc747190783@nixpkgs.nixlore.dev>
In-Reply-To: <145156.rc745269659@nixpkgs.nixlore.dev>
References: <145156@nixpkgs.nixlore.dev> <145156.rc745269659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145156#discussion_r747190783
X-GitHub-Login: thiagokokada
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

The Python file probably. `pulsectl` is a good example:https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pulsectl/default.nix#L14-L18
