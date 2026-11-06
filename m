From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib: Implement settings format for EDN
Date: Fri, 06 Nov 2026 05:00:10 +0000
Message-ID: <197096.rc4489192948@nixpkgs.nixlore.dev>
In-Reply-To: <197096.patch.3b6f179d362e@nixpkgs.nixlore.dev>
References: <197096@nixpkgs.nixlore.dev> <197096.patch.3b6f179d362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197096#discussion_r4489192948
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/edn/default.nix b/pkgs/pkgs-lib/formats/edn/default.nix
> @@ -0,0 +1,274 @@
> [...]
> +*/
> +with lib;
> +{
> +  keywordTransform ? (kw: "${lib.optionalString (!lib.hasPrefix ":" kw) ":"}${kw}"),
> +  formatter ? "${pkgs.zprint}/bin/zprint",
> +}:
> +let
> +  toEdn =

Prefer naming `toEDN` as it is an acronym for “Extensible Data Notation”? Acronym/initialism Precedence: `builtins.{fromJSON,fromTOML,toJSON,toXML}`, `lib.{escapeURL,escapeXML,importJSON,importTOML,literalMD,mkAliasOptionModuleMD,mkAliasOptionModuleMD,mkVMOverride,nameFromURL}`.
