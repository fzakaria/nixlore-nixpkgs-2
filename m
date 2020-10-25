From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: lego run when account is missing
Date: Sun, 25 Oct 2020 01:23:15 +0000
Message-ID: <101482.rc511532915@nixpkgs.nixlore.dev>
In-Reply-To: <101482.patch.e3120397a5a5@nixpkgs.nixlore.dev>
References: <101482@nixpkgs.nixlore.dev> <101482.patch.e3120397a5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101482#discussion_r511532915
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -104,7 +104,12 @@ let
>      mkHash = with builtins; val: substring 0 20 (hashString "sha256" val);
>      certDir = mkHash hashData;
>      domainHash = mkHash "${concatStringsSep " " extraDomains} ${data.domain}";
> -    othersHash = mkHash "${toString acmeServer} ${data.keyType}";
> +    othersHash = mkHash (
> +      "${toString acmeServer} ${data.keyType}"
> +      + (
> +        optionalString (versionOlder "20.09" config.system.stateVersion) data.email

This looks good. I just had a thought that might also apply in general in these stateVersion checks.

Should we, at some point, throw a warning that a user should migrate (at their pace within a release) so we can realistically remove backwards compatibility at some point?
