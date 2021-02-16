From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 06:55:55 +0000
Message-ID: <113247.rc576586123@nixpkgs.nixlore.dev>
In-Reply-To: <113247.patch.50ad4a8c8936@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.patch.50ad4a8c8936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r576586123
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postCheck = ''
    unset NIX_REDIRECTS LD_PRELOAD
  '';
```
