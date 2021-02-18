From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 18 Feb 2021 20:31:20 +0000
Message-ID: <101071.rc578726388@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.05d334cfe265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r578726388
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -34,6 +37,25 @@ in stdenv.mkDerivation rec {
> [...]
> +    install -D -m 644 /dev/stdin $apparmor/bin.ping <<EOF
> +    include <tunables/global>
> +    $out/bin/ping {
> +      include <abstractions/base>
> +      include <abstractions/consoles>
> +      include <abstractions/nameservice>
> +      include "${apparmorRulesFromClosure { name = "ping"; }
> +       ([libcap] ++ optional (!stdenv.hostPlatform.isMusl) libidn2)}"

ofborg complains that `optional` is not defined here. Probably should be `lib.optional`
