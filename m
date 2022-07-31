From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remodel: init at 0.10.0
Date: Sun, 31 Jul 2022 19:00:52 +0000
Message-ID: <181756.rc934026500@nixpkgs.nixlore.dev>
In-Reply-To: <181756.patch.bb0c489414ae@nixpkgs.nixlore.dev>
References: <181756@nixpkgs.nixlore.dev> <181756.patch.bb0c489414ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181756#discussion_r934026500
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/remodel/default.nix b/pkgs/development/tools/remodel/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    Security
  ];
```
