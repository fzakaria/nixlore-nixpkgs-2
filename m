From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Sat, 23 Sep 2023 08:09:53 +0000
Message-ID: <253428.rc1334941181@nixpkgs.nixlore.dev>
In-Reply-To: <253428.rc1332344102@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.rc1332344102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1334941181
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -240,21 +187,54 @@ let
> [...]
> +      # drop special values that should not go into server config block
> +      attrs = removeAttrs serverCfg [ "servername" "genPasswd" ];
> +    in
> +      ''
> +        servername  ${servername}
> +        ${concatLines (concatLists (mapAttrsToList makeDsmSysLines attrs))}
> +      '';
> +

Yes, but the format required here has more deviations from what `formats.keyValue` (and also `formats.ini`) supports:

*   `null` should be skipped
*   `true` should yield a key-only line
*   The `servername` key must be stated before other keys; it acts like a section head.

I don't think one could (or should) accomplish this by extending `keyValue`; it's just too specialised.  Like, e.g., to `gitIni`, one could add a `dsmSys` format, but I feel `tsm-client` doesn't deserve its own (global) format definition in nixpkgs.
