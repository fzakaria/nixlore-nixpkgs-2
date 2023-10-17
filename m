From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Tue, 17 Oct 2023 20:20:09 +0000
Message-ID: <255150.rc1362720436@nixpkgs.nixlore.dev>
In-Reply-To: <255150.rc1335074120@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev> <255150.rc1335074120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#discussion_r1362720436
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -165,6 +165,9 @@ let
>  
>  , ... } @ attrs:
>  
> +assert attrs ? outputHash ->
> +  import ./hash-constraints.nix { inherit lib; } attrs;
> +

I applied a similar change (the suggested snippet was incorrect) and that did solve the increase in allocated memory.

However, it's somewhat less readable than the original, and might be harder to extend if one wants to add other forbidden hashes, or warn (but not throw) on some.
