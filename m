From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 19:17:21 +0000
Message-ID: <113247.rc577074177@nixpkgs.nixlore.dev>
In-Reply-To: <113247.rc576586123@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.rc576586123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r577074177
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-engineio/3.nix b/pkgs/development/python-modules/python-engineio/3.nix
> @@ -0,0 +1,62 @@
> [...]
> +  doCheck = !stdenv.isDarwin;
> +
> +  preCheck = lib.optionalString stdenv.isLinux ''
> +    echo "nameserver 127.0.0.1" > resolv.conf
> +    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf) \
> +      LD_PRELOAD=${libredirect}/lib/libredirect.so
> +  '';
> +  postCheck = "unset NIX_REDIRECTS LD_PRELOAD";

Again copied from default.nix/previous version in 20.09.  I'll fix though.
