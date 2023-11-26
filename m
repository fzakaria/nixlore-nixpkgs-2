From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 26 Nov 2023 16:45:01 +0000
Message-ID: <257525.rc1405432383@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1405432287@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1405432287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405432383
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clevis/default.nix b/pkgs/tools/security/clevis/default.nix
> @@ -29,6 +30,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-3J3ti/jRiv+p3eVvJD7u0ko28rPd8Gte0mCJaVaqyOs=";
>    };
>  
> +  patches = [
> +    # Replaces the clevis-decrypt 300s timeout to a 10s timeout
> +    ./tang-timeout.patch

an alternative could be to write a `.curlrc` with all the timeouts you care about in the configuration directory. but I see the problem.
