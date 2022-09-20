From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.1
Date: Tue, 20 Sep 2022 13:59:52 +0000
Message-ID: <191973.rc975404567@nixpkgs.nixlore.dev>
In-Reply-To: <191973.patch.c5ee4613f6ec@nixpkgs.nixlore.dev>
References: <191973@nixpkgs.nixlore.dev> <191973.patch.c5ee4613f6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191973#discussion_r975404567
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/keydb/default.nix b/pkgs/servers/nosql/keydb/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    openssl
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "USE_SYSTEMD=yes"
> +    "BUILD_TLS=yes"
> +  ];

Fix cross-compilation:
```suggestion
    "AR:=$(AR)"
    "RANLIB:=$(RANLIB)"
    "USEASM=${if stdenv.isx86_64 then "true" else "false"}"
  ];
```
