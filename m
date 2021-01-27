From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Wed, 27 Jan 2021 23:58:49 +0000
Message-ID: <100989.rc565724496@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.04a96e3c8b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r565724496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -1,47 +1,84 @@
> [...]
> +    echo "nameserver 127.0.0.1" > resolv.conf
> +    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
> +    export LD_PRELOAD=${libredirect}/lib/libredirect.so
> +  '') + ''
> +    # increase tolerance for time-based test
> +    substituteInPlace tests/unit/io/utils.py --replace 'delta=.15' 'delta=.3'
>    '';
> +  postCheck = "unset NIX_REDIRECTS LD_PRELOAD";

```suggestion

  postCheck = ''
    unset NIX_REDIRECTS LD_PRELOAD
  '';
```
