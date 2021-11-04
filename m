From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Thu, 04 Nov 2021 01:38:55 +0000
Message-ID: <144561.rc742471429@nixpkgs.nixlore.dev>
In-Reply-To: <144561.rc742468811@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev> <144561.rc742468811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#discussion_r742471429
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -33,12 +24,21 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = true;
> +  # Add `build/` directory (`$PWD`) to LD_LIBRARY_PATH so that the built library
> +  # can be loaded for the tests.
> +  # Adding to LD_LIBRARY_PATH correctly is nontrivial:
> +  #   https://jdhao.github.io/2021/07/03/ld_library_path_empty_item/
> +  #   https://unix.stackexchange.com/questions/162891/append-to-path-like-variable-without-creating-leading-colon-if-unset
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}''$PWD

Done. I've added it as a commit on top so it can easily be reverted if needed.
