From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 18:35:30 +0000
Message-ID: <260240.rc1375492206@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1375483566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1375483566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375492206
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    nmap
> +    rockyou
> +    seclists
> +    wfuzz
> +  ]
> +}:
> +
> +symlinkJoin rec {

> what would you do about packages like nmap that themselfs have a binary as a output? would you go and do a extra derivation that only includes the wordlist or would you be fine with the way we are currently doing it?

For cleanliness sake, I think I'd create the derivation not using `symlinkJoin`, but rather using either `runCommand` or `stdenvNoCC.mkDerivation` and then symlinking the contents inside every packages `$out/share/wordlists`.

However, using `symlinkJoin` shouldn't break anything as long as there's no colliding paths AFAIK.
