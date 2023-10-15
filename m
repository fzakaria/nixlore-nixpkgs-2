From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Sun, 15 Oct 2023 07:20:32 +0000
Message-ID: <257692.rc1359799922@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1359799922
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +      default = pkgs.anki-bin;
> +      defaultText = literalExpression "pkgs.anki-bin";
> +      description = lib.mdDoc "The package to use for the anki command.";
> +    };
> +
> +    host = mkOption {
> +      type = types.str;
> +      default = "localhost";

This doesn't work:
```
Sync server failed: reading SYNC_* env vars

Caused by this error:
  1: invalid IP address syntax
```
I've changed the default to `"::1"` in https://github.com/martinetd/nixpkgs/commit/322322fda044373196df38a9b98515c122f38765 and renamed the option to make more sense, but happy with anything as long as the doc is clear.

(EDIT: `::` -> `::1`... bad me)
