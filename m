From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add maxConcurrentRenewals option
Date: Tue, 08 Aug 2023 12:28:45 +0000
Message-ID: <246665.rc1287046159@nixpkgs.nixlore.dev>
In-Reply-To: <246665.rc1286993884@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev> <246665.rc1286993884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665#discussion_r1287046159
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -428,6 +428,34 @@ let
> [...]
> +      conf = certConfigs."${cert}";
> +      # Same logic for leader as in accountTargets definition
> +      leader = builtins.head accountGroupedCerts."${conf.accountHash}";
> +    in {
> +      name = "acme-${cert}";
> +      value = mkMerge [
> +        conf.renewService
> +        (optionalAttrs (iPaired < numCerts && leader.cert != cert) {

Ah yes that's a bug. 0 should result in no relations
