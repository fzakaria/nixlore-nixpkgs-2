From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:34:41 +0000
Message-ID: <189977.rc1014729605@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014298541@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014298541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014729605
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ln -s -t $out/bin/ ${swift-driver}/bin/*
> +    ''}
> +
> +    ln -s ${swift.man} $man
> +
> +    # This link is here because various tools (swiftpm) check for stdlib
> +    # relative to the swift compiler. It's fine if this is for build-time
> +    # stuff, but we should patch all cases were it would end up in an output.

Definitely a tricky issue. I don't know if this is limited to just the Swift toolchain, or broader.

One simple thing we can do is maybe add a check to one of the leaf packages like sourcekit-lsp, that it doesn't depend on `out`, but `lib`. That way we can catch any regressions in the toolchain, at least.
