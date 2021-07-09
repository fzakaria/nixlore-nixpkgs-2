From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Fri, 09 Jul 2021 17:43:28 +0000
Message-ID: <129573.rc667114724@nixpkgs.nixlore.dev>
In-Reply-To: <129573.rc665718868@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.rc665718868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r667114724
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +,   protobuf ? null
> +,   python3  ? null
> +}:
> +
> +assert stdenv.isDarwin -> IOKit != null;
> +assert trezorSupport -> lib.all (x: x!=null) [ libusb1 protobuf python3 ];
> +
> +stdenv.mkDerivation rec {

I cannot test Darwin, so maybe I rather remove all these things that simply come from the monero template I took.
