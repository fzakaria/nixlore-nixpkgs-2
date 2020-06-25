From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 25 Jun 2020 05:50:39 +0000
Message-ID: <91342.rc445321178@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc445133271@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc445133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r445321178
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "huggingface";
> +    repo = pname;
> +    rev = "python-v${version}";
> +    sha256 = "1f13rmqa0zy9x6hilk8j3pdly287ill6qs0xah6q7d0cj8pf5p8f";
> +  };
> +
> +  cargoSha256 = "0729md01sk3bygbba16bc7pbyh5rnl8c1mcrkydi648zlnnly3a0";

Thanks for catching that!

`name` is used as part of the directory of vendored dependencies. Since `name` was prefixed with `python.libPrefix`, the directory name changed between Python versions, leading to a different hash of the vendored dependencies tarball.

I have now removed the `python.libPrefix` part of the name.
