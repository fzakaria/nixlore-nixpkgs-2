From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulseaudio: fix build on x86_64-darwin
Date: Tue, 10 May 2022 09:34:25 +0000
Message-ID: <172307.rc869029510@nixpkgs.nixlore.dev>
In-Reply-To: <172307.rc869020524@nixpkgs.nixlore.dev>
References: <172307@nixpkgs.nixlore.dev> <172307.rc869020524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172307#discussion_r869029510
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

Moved all those patches to be conditionally thanks to the reason above, and also to avoid a mass-rebuild in Linux.
