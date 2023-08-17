From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 16:22:13 +0000
Message-ID: <249297.rc1297456948@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1297128398@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1297128398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1297456948
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
> @@ -0,0 +1,34 @@
> [...]
> +    aarch64-linux = {platform = ""; hashes = {cp39 = ""; cp310 = "";};};
> +  };
> +  selected = all."${system}";
> +in
> +{
> +  hash = selected.hashes."${pythonVersion}";
> +  platform = selected.platform;
> +}

that shouldn't happen though, nix evaluation is lazy and so nothing that isn't used is evaluated. ofborg is evaluating because it wants to use it.
We are missing something.
I'm going to run a few tests this weekend.
