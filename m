From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sun, 06 Dec 2020 03:42:25 +0000
Message-ID: <105968.rc536946922@nixpkgs.nixlore.dev>
In-Reply-To: <105968.rc536830279@nixpkgs.nixlore.dev>
References: <105968@nixpkgs.nixlore.dev> <105968.rc536830279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105968#discussion_r536946922
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -46,7 +55,6 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DENABLE_TESTS=OFF"
> -    "-DUSE_INTERNAL_LLVM_LIBRARY=OFF"

True, but I reckon most people compiling it from source won't care much about a one-time 10ish minute saving (at least on my hardware)

The majority of users will be grabbing it from cache.nixos.org

I'm open to making this configurable with a default to `OFF`
