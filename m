From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 17:33:22 +0000
Message-ID: <90706.rc443719379@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441975661@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441975661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443719379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch
> +  ];
> +
> +  preConfigure = ''
> +    cd prom
> +    export TEST=0

Could you add a comment why this is needed? Looking at https://github.com/digitalocean/prometheus-client-c/blob/0c15e7e45ad0c3726593591fdd7d8f2fde845fe3/prom/CMakeLists.txt#L124-L126, I would expect this enables building the tests but then you are not running them.
