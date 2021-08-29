From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: init at 2021-08-26-c6c31aa
Date: Sun, 29 Aug 2021 20:27:55 +0000
Message-ID: <135723.rc698066483@nixpkgs.nixlore.dev>
In-Reply-To: <135723.rc696220667@nixpkgs.nixlore.dev>
References: <135723@nixpkgs.nixlore.dev> <135723.rc696220667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135723#discussion_r698066483
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uxn/default.nix b/pkgs/misc/uxn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = pname;
> +    rev = "c6c31aa81546ac2348efd4031e3130ca22e9d9a0";
> +    sha256 = "0r3qpx4cwbd9plp4y0yk14ys3impm31d47sa93d4n7vr4j7p7aim";
> +  };
> +
> +  buildInputs = [ SDL2 ];
> +
> +  buildPhase = ''

Yeah, it's not super elegant but at least there's not too much going on.

There is a `build.sh` in the repo but it does a bunch of things I don't think we should be doing, such as copying binaries to the home directory and even launching the emulator itself. The latter does end up failing because the environment doesn't match expectations (`$DISPLAY` isn't set or something like that) but all in all it felt less hacky performing a few manual steps than trying to work with the script.
