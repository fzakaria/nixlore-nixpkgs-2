From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulseaudio: fix build on x86_64-darwin
Date: Tue, 10 May 2022 09:24:52 +0000
Message-ID: <172307.rc869020524@nixpkgs.nixlore.dev>
In-Reply-To: <172307.patch.ee67a98c5850@nixpkgs.nixlore.dev>
References: <172307@nixpkgs.nixlore.dev> <172307.patch.ee67a98c5850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172307#discussion_r869020524
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -45,6 +45,18 @@ stdenv.mkDerivation rec {
> [...]
> +    # TODO (not sent upstream)
> +    ./0002-Ignore-SCM_CREDS-on-macOS.patch
> +    ./0003-Disable-z-nodelete-on-darwin.patch
> +    ./0004-Prefer-clock_gettime.patch
> +    ./0005-Include-poll-posix.c-on-darwin.patch
> +    ./0006-Only-use-version-script-on-GNU-ish-linkers.patch
> +    ./0007-Adapt-undefined-link-args-per-linker.patch
> +    ./0008-Use-correct-semaphore-on-darwin.patch

I am not sure how I feel about all those non-upstreamed patches. For one thing they should only affect Darwin, but for other I feel like this will introduce a huge amount of burden until we upstream them (and I am not really interested in doing so, since I have no context).

I would propose that we make them conditional for Darwin and let it break on the next release (that is already cut in `master` but not released yet AFAIK), just to ship it to 22.05. Them on `master` after PA 16.0 bump it will probably break again, but we can go and merge and eventually someone interested in Darwin can fix the patches later. WDYT?

BTW, my reasoning for this is that this package seems broken in `master` for a long time, and the only reason it got to our attention right now is the ZHF. So it doesn't seem a package that darwin users care too much (it is not dependency for a huge amount of packages there).
