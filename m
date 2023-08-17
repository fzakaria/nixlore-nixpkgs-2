From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 15:58:36 +0000
Message-ID: <249297.rc1297431265@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1297128398@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1297128398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1297431265
X-GitHub-Login: Avaq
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

Maybe ofborg is evaluating our `src` property for all systems, even though it has no intention of actually instantiating the derivation on the systems that aren't supported?
