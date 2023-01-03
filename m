From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:30:05 +0000
Message-ID: <202347.rc1060695907@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060695907
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -313,51 +256,58 @@ in rec {
> [...]
> +      export CXX="clang++ $flags --stdlib=libc++ -lc++abi -isystem$tools/include/c++/v1 -rpath $tools/lib"
> +
> +      # NOTE: These tests do a separate 'install' step (using cp), because
> +      # having clang write directly to the final location apparently will make
> +      # running the executable fail signature verification. (SIGKILL'd)
> +      #
> +      # Suspect this is creating a corrupt entry in the kernel cache, but it is
> +      # unique to cctools ld. (The problem goes away with `-fuse-ld=lld`.)

This is annoying and took long to debug. I've also seen it happen sporadically in Perl builds when it tries to run `miniperl`. Maybe we can fix cctools to write to a temporary file then rename. I've not yet looked at how LLD works and if it does something similar. I'm also suspicious Apple may have fixed this already, because Xcode's `ld` reports a much larger version number.
