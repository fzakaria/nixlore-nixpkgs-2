From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 21:42:14 +0000
Message-ID: <215551.rc1103700884@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1103678691@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1103678691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103700884
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    makeWrapper
> +    meson
> +    ninja
> +    pkg-config
> +    cmake
> +    openssl
> +    qemu-utils
> +    asciidoc

I was struggling with deciding what order should be used here. Many derivations in nixpkgs don't use lexicographical order. I would suggest to keep `buildInputs` sorted, but for attribute set on top of nix file I suggest to place all things related to nix tooling (like lib or fetchFromGitLab) on top of other arguments.
