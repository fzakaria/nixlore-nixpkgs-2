From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Wed, 17 May 2023 03:19:21 +0000
Message-ID: <225549.rc1195884286@nixpkgs.nixlore.dev>
In-Reply-To: <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev> <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549#discussion_r1195884286
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -2,25 +2,32 @@
>  , stdenv
>  , rustPlatform
>  , fetchFromGitHub
> +, pkg-config
> +, openssl
> +# libgit2-sys doesn't support libgit2 1.6 yet

Maybe change this to something like

```
# waiting on gex to update to libgit2-sys >= 0.15
```

(https://github.com/rust-lang/git2-rs/blob/41526ca62894cd68399148e3ec79c3e68c568f1e/libgit2-sys/CHANGELOG.md?plain=1#L31)
