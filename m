From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: reinit at 6.1.0-beta.1
Date: Mon, 12 Dec 2022 13:23:53 +0000
Message-ID: <199592.rc1045823091@nixpkgs.nixlore.dev>
In-Reply-To: <199592.patch.bd35bc1f873a@nixpkgs.nixlore.dev>
References: <199592@nixpkgs.nixlore.dev> <199592.patch.bd35bc1f873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199592#discussion_r1045823091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,139 +1,12 @@
> [...]
> -  # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/Signal/resources/app.asar"
> -  # (Alternatively we could try to patch the asar archive, but that requires a
> -  # few additional steps and might not be the best idea.)
> -
> -  src = fetchurl {
> -    url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_${version}_amd64.deb";
> -    sha256 = "sha256-7Cojhz3wBPd/13uVg2MgJXvR9QMPZcwBibk/sCrRMAE=";
> +{ callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {

Normally we would just duplicate callPackage and the path
