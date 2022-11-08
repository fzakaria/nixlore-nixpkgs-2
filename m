From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Tue, 08 Nov 2022 12:03:43 +0000
Message-ID: <199504.rc1016534001@nixpkgs.nixlore.dev>
In-Reply-To: <199504.patch.6cda60a297ab@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev> <199504.patch.6cda60a297ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#discussion_r1016534001
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -21,11 +21,19 @@ in
>    options = {
>  
>      boot.kernel.sysctl = mkOption {
> +      type = types.submodule {
> +        freeformType = types.attrsOf sysctlOption;
> +        options."net.core.rmem_max" = mkOption {
> +          type = types.ints.unsigned // {
> +            merge = loc: defs: foldl (a: b: lib.max a.value b.value) {value = 0;} defs;

Since this merge function does not consider priority (usually using [`filterOverrides`][1]), users cannot use `mkForce` to set this value.

If priority is considered, IMHO these four services defining `net.core.rmem_max` can ramain unchanged.


[1]: https://github.com/NixOS/nixpkgs/blob/f6072a8d7b1520194453e27be1fd59a28c751a7f/lib/modules.nix#L832
