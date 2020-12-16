From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: lego run when account is missing
Date: Wed, 16 Dec 2020 18:39:21 +0000
Message-ID: <101482.rc544533703@nixpkgs.nixlore.dev>
In-Reply-To: <101482.rc511532915@nixpkgs.nixlore.dev>
References: <101482@nixpkgs.nixlore.dev> <101482.rc511532915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101482#discussion_r544533703
X-GitHub-Login: m1cr0man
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

So in the newer PR, I actually done away with this logic. This was written under the assumption that there was still rate limit issues with multiple certs being generated, but that's not the case now.
