From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:16:23 +0000
Message-ID: <169005.rc851700209@nixpkgs.nixlore.dev>
In-Reply-To: <169005.patch.a67950f20b97@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.patch.a67950f20b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851700209
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -160,5 +160,5 @@ stdenvNoCC.mkDerivation {
>    '';
>  
>    inherit meta;
> -  inherit passthru;
> +  passthru = { inherit url; } // passthru;

This seems like something to be discussed and not nonchalantly introduced updating a package.
I don't have a problem with it, but haven't really thought about it a lot.  Fetching `url` back does seem useful, and I see it helps a bit for how the devilutionx expression is structured.

Alternatively, it'd be easy enough to just introduce a helper function in devilutionx that either does effectively this (put `url` in `passthru`), or returns both the resulting store path and the fetched url together: `fetch = url: hash: { src = fetchurl { inherit url hash; }; inherit url; }; asio = fetch "https://..." "sha256-..."; ...` or maybe something little tidier :).  And in the substitutions each accesses `asio.url` and `asio.src`.

Anyway if fetchurl has a `.url` what you have sounds great, but `fetchurl` is not usually casually modified like this.
