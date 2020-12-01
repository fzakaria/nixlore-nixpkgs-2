From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 01 Dec 2020 09:48:57 +0000
Message-ID: <101071.rc533243962@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r533243962
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -44,6 +47,25 @@ in stdenv.mkDerivation rec {
> [...]
> +    install -D /dev/stdin $apparmor/bin.ping <<EOF
> +    include <tunables/global>
> +    $out/bin/ping {
> +      include <abstractions/base>
> +      include <abstractions/consoles>
> +      include <abstractions/nameservice>
> +      include "${apparmorRulesFromClosure {}
> +       ([libcap] ++ optional (!stdenv.hostPlatform.isMusl) libidn2)}"

This could just be buildInputs, to dedup
