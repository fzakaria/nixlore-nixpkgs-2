From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 12:51:49 +0000
Message-ID: <122439.rc629332214@nixpkgs.nixlore.dev>
In-Reply-To: <122439.rc629232350@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.rc629232350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629332214
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -170,7 +170,7 @@ let
>      else if k == "ServerTransportPlugin" then
>        optionalString (v.transports != []) "${concatStringsSep "," v.transports} exec ${v.exec}"
>      else if k == "HidServAuth" then
> -      concatMapStringsSep "\n${k} " (settings: settings.onion + " " settings.auth) v

Indeed, a `+` is missing and `concatMapStringsSep` should be removed because `listsAsDuplicateKeys = true`.
