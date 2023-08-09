From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Wed, 09 Aug 2023 03:14:20 +0000
Message-ID: <233892.rc1287884133@nixpkgs.nixlore.dev>
In-Reply-To: <233892.rc1285128127@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.rc1285128127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1287884133
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-ev/default.nix b/pkgs/development/libraries/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hare
> +  ];
> +
> +  preConfigure = ''
> +    export HARECACHE=$(mktemp -d)
> +  '';
> +
> +  installFlags = [ "PREFIX=" "DESTDIR=$(out)" ];

okay, `hare-ev` and `hare-json` are safe with `PREFIX=$(out)` too 👍️ thanks for pointing me to those better practices.
