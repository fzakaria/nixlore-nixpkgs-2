From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add maxConcurrentRenewals option
Date: Tue, 08 Aug 2023 11:38:44 +0000
Message-ID: <246665.rc1286993884@nixpkgs.nixlore.dev>
In-Reply-To: <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev> <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665#discussion_r1286993884
X-GitHub-Login: osnyx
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

Do we require a setting of `maxConcurrentRenewals` that disables concurrency limits altogether? When setting `maxConcurrentRenewals = 0`, which achieves this behaviour in #244511, each service receives a `After=` relationship towards itself.
While the services still appear to run fine and now have no concurrency limit, this is a bit awkward.
