From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gen-license: init at 0.1.2
Date: Fri, 21 Jul 2023 03:24:07 +0000
Message-ID: <244600.rc1270189174@nixpkgs.nixlore.dev>
In-Reply-To: <244600.patch.1242a9d55eae@nixpkgs.nixlore.dev>
References: <244600@nixpkgs.nixlore.dev> <244600.patch.1242a9d55eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244600#discussion_r1270189174
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gen-license/default.nix b/pkgs/development/tools/gen-license/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-YZcycLQ436cjr2YTT7TEyMdeLTOl9oEfa5x3lgnnYyo=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";
> +
> +  buildInputs = lib.optional stdenv.isDarwin [ Security ];

```suggestion
  buildInputs = lib.optional stdenv.isDarwin Security;
```
oops! this is my bad (causes nested lists without this change)
