From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchvision: 0.2.1 -> 0.8.2
Date: Wed, 30 Dec 2020 06:11:25 +0000
Message-ID: <107925.rc549946361@nixpkgs.nixlore.dev>
In-Reply-To: <107925.patch.d198cbabe7c6@nixpkgs.nixlore.dev>
References: <107925@nixpkgs.nixlore.dev> <107925.patch.d198cbabe7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107925#discussion_r549946361
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -1,30 +1,48 @@
> [...]
> +  TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/";
> +
> +  buildInputs = [ libjpeg_turbo libpng ];
> +
> +  propagatedBuildInputs = [ numpy pillow pytorch scipy ];
> +
> +  # checks fail to import _C.so and various other failures
> +  doCheck = false;

I think this needs to be moved to `installCheckPhase`.
