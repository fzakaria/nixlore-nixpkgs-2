From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Sun, 06 Jun 2021 17:15:43 +0000
Message-ID: <121055.rc646161362@nixpkgs.nixlore.dev>
In-Reply-To: <121055.rc646160495@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev> <121055.rc646160495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r646161362
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -1,14 +1,20 @@
> [...]
> +{ pkgspath ? ../../.., test-pkgspath ? pkgspath
> +, system ? builtins.currentSystem, crossSystem ? null, bootstrapFiles ? null
> +}:
> +
> +let cross = if crossSystem != null
> +      then { inherit crossSystem; }
> +      else {};
> +    custom-bootstrap = if bootstrapFiles != null

Yep, as I described [here](https://github.com/NixOS/nixpkgs/pull/121055#issuecomment-852429669).
