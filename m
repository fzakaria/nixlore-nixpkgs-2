From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 16 Jan 2023 19:00:54 +0000
Message-ID: <189977.rc1071519702@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014298541@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014298541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1071519702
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

Yes, I think GitHub is doing some lazy loading magic in the web view, so browser search doesn't always work on the PR diff page, but I added it in two places:
- sourcekit-lsp: https://github.com/NixOS/nixpkgs/pull/189977/files#diff-4191205209f1c1bcaaa98e4a3190a5cb68c5e80551435b51586f2195191dabd7R61-R63
- swift-docc: https://github.com/NixOS/nixpkgs/pull/189977/files#diff-c379d74ab420d5a2b9d77b6c4706af94c27f09ab616ba01a5ff5ffb022090e15R42-R44
