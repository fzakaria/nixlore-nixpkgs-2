From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 08:30:10 +0000
Message-ID: <238777.rc1236612565@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235494633@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235494633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1236612565
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    cp -r ../addon/linux_esdm_es/*.patch $out/addon/linux_esdm_es/
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.chronox.de/esdm.html";
> +    description = "Entropy Source and DRNG Manager in user space";
> +    license = [ lib.licenses.gpl2Only lib.licenses.bsd3 ];
> +    platforms = lib.platforms.all;

esdm-server should run on different platforms. esdm-cuse-{urandom,random} and esdm-proc are Linux only.
