From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 10:20:07 +0000
Message-ID: <157056.rc816634635@nixpkgs.nixlore.dev>
In-Reply-To: <157056.patch.457622b3f01c@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.patch.457622b3f01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r816634635
X-GitHub-Login: roberth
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

Please inline `fix'` here.
That will be at least as clear, while offsetting some of the minor performance loss in this PR. ([memory stats](https://github.com/NixOS/nixpkgs/pull/157056/checks?check_run_id=5316591439))
