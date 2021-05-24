From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 11:37:04 +0000
Message-ID: <124210.rc637882536@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642168@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637882536
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  doCheck = true;
> +  checkInputs = [ inetutils wget ];
> +  checkFlags = [ "-dx" "VERBOSE=yes" ] ++ optional (!cgiSupport) "CGITESTS=";
> +
> +  installPhase = ''
> +    install -m755 -Dt $out/bin bozohttpd
> +    install -m644 -Dt $out/share/man/man8 bozohttpd.8

This has been replaced entirely by bmake's own `make install` target.
