From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 16:06:33 +0000
Message-ID: <145157.rc745769995@nixpkgs.nixlore.dev>
In-Reply-To: <145157.rc745750453@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.rc745750453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745769995
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Remove unecessary tests (valgrind, coverage)
> +  patches = [ ./Makefile.patch ];
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    install -D libcds.so -t $out/usr/lib/
> +  '';

@figsoda i'm not sure. afaik /usr/lib is for user programs under /usr/bin (like stargate?), and /lib is for essential libraries for the system. more info at https://tldp.org/LDP/Linux-Filesystem-Hierarchy/html/lib.html and https://tldp.org/LDP/Linux-Filesystem-Hierarchy/html/usr.html
