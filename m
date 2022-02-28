From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 28 Feb 2022 22:01:42 +0000
Message-ID: <156533.rc816283842@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc814996412@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc814996412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r816283842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -475,26 +474,54 @@ rec {
> [...]
> +      optionTreeToOption = decl:
> +        if isOption decl.options
> +        then decl
> +        else decl // {
> +            options = mkOption {
> +              type = types.submoduleWith {
> +                modules = [ { options = decl.options; } ];
> +              };

Added `null` support, but only when merging.
