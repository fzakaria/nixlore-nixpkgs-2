From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 20:15:35 +0000
Message-ID: <119852.rc616147785@nixpkgs.nixlore.dev>
In-Reply-To: <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev> <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#discussion_r616147785
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1fl3lingb4wdh6bz4calzbibixg44wnnwi1qh0js1ijp8b6ll560";
> +  };
> +
> +  cargoSha256 = "10p8di71w7hn36b1994wgk33fnj641lsp80zmccinlg5fiwyzncx";
> +
> +  nativeBuildInputs = [ openssl pkg-config installShellFiles ];

```suggestion
  nativeBuildInputs = [ installShellFiles ]
    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl pkg-config ];
```

I haven't noticed it the first time around, but why do you have openssl in both `nativeBuildInputs` and `buildInputs`? Does it not work with just `buildInputs`?
