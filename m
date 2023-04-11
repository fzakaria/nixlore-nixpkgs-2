From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 11 Apr 2023 06:29:44 +0000
Message-ID: <225051.rc1162355172@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1162355172
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -1,182 +1,261 @@
> [...]
> +
> +    # Default to run the tests
> +    doCheck = previousAttrs.doCheck or true;
> +
> +    # These phases will be shared with the 'go-modules` sub-derivation
> +    # so we give them default values if not specified.
> +    preUnpack = previousAttrs.preUnpack or null;
> +    unpckPhase = previousAttrs.unpckPhase or null;

```suggestion
    unpackPhase = previousAttrs.unpackPhase or null;
```
