From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 16:35:22 +0000
Message-ID: <113402.rc577762547@nixpkgs.nixlore.dev>
In-Reply-To: <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev> <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#discussion_r577762547
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zasm/default.nix b/pkgs/development/compilers/zasm/default.nix
> @@ -1,20 +1,22 @@
> [...]
> -    repo = "zasm";
> -    rev = "f1424add17a5514895a598d6b5e3982579961519";
> -    sha256 = "1kqnqdqp2bfsazs6vfx2aiqanxxagn8plx8g6rc11vmr8yqnnpks";
> +  version = "4.4.7";
> +
> +  # do not use fetchFromGitHub since that results in different sha256
> +  # hashes on macOS and Linux
> +  src = fetchurl {

I think we should try either `builtins.fetchTarball` or `builtins.fetchGit`
