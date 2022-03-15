From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-release: preserve fields from being excessively quoted
Date: Tue, 15 Mar 2022 10:02:31 +0000
Message-ID: <164068.rc826785815@nixpkgs.nixlore.dev>
In-Reply-To: <164068.rc826783439@nixpkgs.nixlore.dev>
References: <164068@nixpkgs.nixlore.dev> <164068.rc826783439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164068#discussion_r826785815
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -8,8 +8,13 @@ let
>      concatStringsSep mapAttrsToList toLower
>      literalExpression mkRenamedOptionModule mkDefault mkOption trivial types;
>  
> +  # Attributes to exclude from escaping
> +  needsEscaping = s: null != builtins.match "[a-zA-Z0-9]+" s;
> +  escapeIfNeccessary = s: if needsEscaping s then s else ''"${s}"'';

maybe you mean `lib.escape [ "\\" "\""]`?
