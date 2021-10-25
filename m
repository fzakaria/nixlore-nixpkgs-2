From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 20:09:42 +0000
Message-ID: <133604.rc735924004@nixpkgs.nixlore.dev>
In-Reply-To: <133604.rc735546552@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.rc735546552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r735924004
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -5,11 +5,20 @@
> [...]
>  let
>    # 0.3.4 would change hashes: https://github.com/NixOS/nixpkgs/issues/25154
>    patchutils = buildPackages.patchutils_0_3_3;
>  in
> -{ stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
> +
> +{ stripLen ? 0
> +, decode ? "cat" # custom command to decode patch e.g. base64 -d

Then that's not cat. `cat` does not care about the content. Bytes goes in, bytes goes out, never a miscommunication. 

What `bat` is doing here is caring for end-users *accidentally sending binary content to the terminal*. Here *the terminal* does not like binary. And it's only when `stdout` is attached to the terminal, as stated "*but will be present if the output of 'bat' is piped*".

Use of `cat` here is basically like defaulting to the identity function `f(x) = x`. Furthermore always piping into `cat` helps prevent accidental regressions in the pipe-based use cases, as it will always be exercised even if needlessly so.
