From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-apps: init at 0.0.8-rc5
Date: Thu, 29 Dec 2022 16:57:18 +0000
Message-ID: <208255.rc1059059057@nixpkgs.nixlore.dev>
In-Reply-To: <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
References: <208255@nixpkgs.nixlore.dev> <208255.patch.d050d9d91d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208255#discussion_r1059059057
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-apps/default.nix b/pkgs/applications/radio/ax25-apps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "https://linux-ax25.in-berlin.de/pub/ax25-apps/ax25-apps-${version}.tar.gz";
> +    sha256 = "sha256-MzQOIyy5tbJKmojMrgtOcsaQTFJvs3rqt2hUgholz5Y=";
> +  };
> +
> +  configureFlags = [
> +    "--sysconfdir=/etc"
> +    "--program-transform-name=s@^call$@ax&@;s@^listen$@ax&@"

Common to have 2 of the binaries in this pkg prefixed with `ax`. Matching spec.in from pkg source: https://linux-ax25.in-berlin.de/cgit/ax25-apps.git/tree/ax25-apps.spec.in#n30
