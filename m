From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules/mk*Module: give resulting modules meaningful keys
Date: Tue, 25 Jul 2023 00:15:25 +0000
Message-ID: <245274.rc1272872417@nixpkgs.nixlore.dev>
In-Reply-To: <245274.rc1272870182@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev> <245274.rc1272870182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274#discussion_r1272872417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1034,7 +1034,8 @@ let
>    */
>    mkRemovedOptionModule = optionName: replacementInstructions:
>      { options, ... }:
> -    { options = setAttrByPath optionName (mkOption {
> +    { key = "lib/modules.nix#mkRemovedOptionModule-${showOption optionName}";

It seemed to me that `key` defaults to `_file` normally, so I assumed that it's not possible to pass `_file` and `key` to `disabledModules` to get more precise filtering, but I'd need to confirm that suspicion.
