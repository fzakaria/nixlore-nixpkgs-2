From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.brotli: fix patch
Date: Thu, 05 Nov 2020 22:18:02 +0000
Message-ID: <102967.rc518403892@nixpkgs.nixlore.dev>
In-Reply-To: <102967.patch.23c9f188796d@nixpkgs.nixlore.dev>
References: <102967@nixpkgs.nixlore.dev> <102967.patch.23c9f188796d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102967#discussion_r518403892
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
> @@ -15,11 +15,12 @@ stdenv.mkDerivation rec {
> [...]
> -    sha256 = "1bghbdvj24jrvb0sqfdif9vwg7wx6pn8dvl6flkrcjkhpj0gi0jg";
> -  });
> +  patches = stdenv.lib.optional staticOnly ./static.patch;
> +  #(fetchpatch {
> +  #  # from https://github.com/google/brotli/pull/655
> +  #  url = "https://github.com/google/brotli/commit/7289e5a378ba13801996a84d89d8fe95c3fc4c11.patch";
> +  #  sha256 = "1bghbdvj24jrvb0sqfdif9vwg7wx6pn8dvl6flkrcjkhpj0gi0jg";
> +  #});

What was the fetch issue? I see you opted to commit the patch.
