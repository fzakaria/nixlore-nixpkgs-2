From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Mon, 19 Dec 2022 22:29:37 +0000
Message-ID: <206915.rc1052693116@nixpkgs.nixlore.dev>
In-Reply-To: <206915.rc1052659239@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.rc1052659239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1052693116
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,6 +478,19 @@ in
>  lib.extendDerivation
>    validity.handled
>    ({
> +     # a recreation in Nix of the derivation produced by the cli when calling `nix develop`

> `nix develop` is not suitable for further development, pardon the pun. We should fix it first, by moving its implementation to stdenv, where it belongs. That change will subsume this PR in a way that's sustainable.

That is kinda the whole point of this PR. :sweat_smile: 

But seriously, even if we get a your new implementation setup really quickly we are still going to have users using versions with the old behavior for quite some time. I realize that it is duplicate code but since we can't use IFD there is not much we can do about it. But if `nix develop` is really legacy, then it really shouldn't drift much no?

Besides, even if the hash does change from what `nix develop` produces, it is still usable directly with `nix develop` _et al._ and in that case, it produces the same derivation already. So instead of `nix develop .#foo` one can do `nix develop .#foo.developDerivation` and ensure that there is no breakage between invocations.

In any case, this removes the "magic" of `nix develop` right now, by allowing us to reference its shell derivation as a regular old Nix value.
