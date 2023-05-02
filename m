From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 09:32:56 +0000
Message-ID: <229433.rc1182318137@nixpkgs.nixlore.dev>
In-Reply-To: <229433.patch.333b6ce59d58@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.patch.333b6ce59d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182318137
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -95,6 +95,9 @@ stdenv.mkDerivation rec {
>      install -Dm644 include/bqnffi.h -t "$dev/include"
>      install -Dm755 libcbqn${stdenv.hostPlatform.extensions.sharedLibrary} -t "$lib/lib"
>    ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -id $lib/lib/libcbqn.dylib $lib/lib/libcbqn.dylib

Should be possible to use fixDarwinDylibNames for this instead.
