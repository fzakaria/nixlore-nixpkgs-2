From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Fri, 18 Feb 2022 09:44:02 +0000
Message-ID: <160259.rc809832618@nixpkgs.nixlore.dev>
In-Reply-To: <160259.rc808741166@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev> <160259.rc808741166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#discussion_r809832618
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -38,6 +39,7 @@ in stdenv.mkDerivation rec {
>      python3
>      libxslt
>    ] ++ lib.optionals enableValgrindTests [
> +    glibc.debug

Good question...!
I'm not sure every use-case of `valgrind` (in and out of nixpkgs) would expect `glibc` debug infos to be available. Maybe. 🤷
