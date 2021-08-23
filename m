From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Mon, 23 Aug 2021 22:00:10 +0000
Message-ID: <134969.rc694338123@nixpkgs.nixlore.dev>
In-Reply-To: <134969.rc694329663@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.rc694329663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r694338123
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -5,11 +5,11 @@ let
> [...]
>    inherit (lib.strings) concatStringsSep sanitizeDerivationName;
> -  inherit (lib.lists) fold foldr concatMap concatLists;
> +  inherit (lib.lists) foldr foldl' concatMap concatLists;
>  in
>  
>  rec {
> -  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr;
> +  inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr elemAt;

sorry about this, I was too nervous I forgot to 1) check in a repl, 2) double check my code.
