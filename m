From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 10:42:42 +0000
Message-ID: <157056.rc816652498@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc816634635@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc816634635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r816652498
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -107,7 +107,7 @@ rec {
>    # Same as `makeExtensible` but the name of the extending attribute is
>    # customized.
>    makeExtensibleWithCustomName = extenderName: rattrs:
> -    fix' rattrs // {
> +    fix' (self: rattrs self // {

Oh yeah, I overlooked that in your earlier comment. I agree that `let` is clearer. Will fix (well, unfix 😅) when I get home
