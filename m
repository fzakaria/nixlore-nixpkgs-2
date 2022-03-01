From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 15:47:38 +0000
Message-ID: <157056.rc816896333@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc816634635@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc816634635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r816896333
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

Judging from the initial discussion when this was introduced (https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216246576, https://github.com/NixOS/nixpkgs/pull/15095#discussion_r82450528), I'd say `__unfix__` can be safely removed as its role is fulfilled by the extender attribute. I've left it in for now.
