From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 22:46:16 +0000
Message-ID: <90706.rc443865950@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442089406@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442089406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443865950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +     # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
> +     # installs headers in /usr/include (absolute)
> +    ./fix-install-dir.patch

Could you also `fetchpatch` `https://github.com/digitalocean/prometheus-client-c/commit/5fcedeb506b7d47dd7bab35797f2c3f23db6fe10.patch` first? Hopefully, that should make the patch apply and also resolve the `TEST` issue.
