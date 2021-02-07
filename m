From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sun, 07 Feb 2021 18:22:45 +0000
Message-ID: <112110.rc571661449@nixpkgs.nixlore.dev>
In-Reply-To: <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571661449
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rust/default.nix b/pkgs/tools/networking/ht-rust/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "ht";
> +    rev = "v${version}";
> +    sha256 = "cr/iavCRdFYwVR6Iemm1hLKqd0OFG1iDmxpQ9fiwOmU=";
> +  };
> +
> +  cargoSha256 = "uB23/9AjPwCwf9ljE8ai7zJQZqE0SoBPzRqqBOXa9QA=";
> +
> +  buildInputs = [ ] ++ lib.optional stdenv.isDarwin Security;

```
buildInputs = lib.optional stdenv.isDarwin Security;
```

or even better:

```
buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
