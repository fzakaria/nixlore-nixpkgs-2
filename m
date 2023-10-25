From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 12:26:31 +0000
Message-ID: <260240.rc1371673420@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371673420
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ]
> +}:
> +
> +symlinkJoin rec {
> +  pname = "wordlists";
> +  version = "unstable-2023-10-10";
> +
> +  name = "${pname}-${version}";

I believe this is implicitly almost always the case. While the implementation is a bit noisy, have a look at the last few lines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L299-L325. `rec` can probably be dropped as well, if this goes away.
