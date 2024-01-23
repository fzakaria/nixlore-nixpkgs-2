From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: Cherry-pick upstream fixes for `pthread_yield` errors
Date: Tue, 23 Jan 2024 00:58:46 +0000
Message-ID: <254739.rc1462606328@nixpkgs.nixlore.dev>
In-Reply-To: <254739.rc1462304826@nixpkgs.nixlore.dev>
References: <254739@nixpkgs.nixlore.dev> <254739.rc1462304826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254739#discussion_r1462606328
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/default.nix b/pkgs/applications/terminal-emulators/syncterm/default.nix
> @@ -8,7 +8,15 @@ stdenv.mkDerivation rec {
> [...]
>      sha256 = "19m76bisipp1h3bc8mbq83b851rx3lbysxb0azpbr5nbqr2f8xyi";
>    };
> -  sourceRoot = "${pname}-${version}/src/syncterm";
> +
> +  patches = [
> +    # Cherry-picks from the upstream Synchronet tree, removing calls to `pthread_yield`.
> +    # See upstream issue: https://gitlab.synchro.net/main/sbbs/-/issues/299
> +    ./0001-deprecate-pthread-yield-851627df.patch

Done!
