From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anevicon: init at 0.1.0
Date: Thu, 22 Apr 2021 01:17:28 +0000
Message-ID: <120043.rc617995680@nixpkgs.nixlore.dev>
In-Reply-To: <120043.patch.5de753630495@nixpkgs.nixlore.dev>
References: <120043@nixpkgs.nixlore.dev> <120043.patch.5de753630495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120043#discussion_r617995680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/anevicon/default.nix b/pkgs/tools/networking/anevicon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1m3ci7g7nn28p6x5m85av3ljgszwlg55f1hmgjnarc6bas5bapl7";
> +  };
> +
> +  cargoSha256 = "1g15v13ysx09fy0b8qddw5fwql2pvwzc2g2h1ndhzpxvfy7fzpr1";
> +
> +  buildInputs = lib.optional stdenv.isDarwin Security;

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
