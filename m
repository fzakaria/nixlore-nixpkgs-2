From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 01 Dec 2020 10:10:28 +0000
Message-ID: <101071.rc533270385@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc533243962@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc533243962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r533270385
X-GitHub-Login: ju1m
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

Indeed, but I don't think this a good habit to take and example to provide, because the dependencies of a package are not necessarily the same as the dependencies of a specific executable of this package. For instance here the `tftpd` in the same package does not depend on `libpcap` nor `libidn2` (according to `ldd`). Same could apply to `ping` in the future if another executable needs a `buildInputs` item not required by `ping`. This mismatch is [the main reason](https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705606683) why this PR moves AppArmor profiles from NixOS to Nixpkgs.
