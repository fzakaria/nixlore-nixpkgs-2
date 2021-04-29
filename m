From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 29 Apr 2021 10:27:00 +0000
Message-ID: <119942.rc622922375@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc620473502@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc620473502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r622922375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -354,7 +363,14 @@ in rec {
> [...]
> -           overrideAttrs = f: mkDerivation (attrs // (f attrs));
> +           overrideAttrs = f:
> +              remakeDerivation (
> +                  # remakeDerivation will pass us the original function
> +                  oldf:
> +                    # this function body is exactly like a mkDerivation argument
> +                    { this, ... }@t:
> +                    let attrs = oldf t; in attrs // f (attrs // { inherit this; })

:100: 

I thought of doing `self: super:` but considered it too ugly. I didn't quite realize we could do reflection inside the partially applied function cheaply.

> we can get rid off rec { ... } mkDerivation arguments which are hard to override.

This is definitely a possibility, even before the refactor, but I got an objection about this (big) change earlier. Whether or not the community wants to change "style" is not in any way dictated by this PR though.
