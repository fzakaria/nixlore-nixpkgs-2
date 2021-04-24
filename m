From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add further SystemCallFilters
Date: Sat, 24 Apr 2021 15:49:43 +0000
Message-ID: <120530.rc619675475@nixpkgs.nixlore.dev>
In-Reply-To: <120530.patch.d8876dba087d@nixpkgs.nixlore.dev>
References: <120530@nixpkgs.nixlore.dev> <120530.patch.d8876dba087d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120530#discussion_r619675475
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -68,7 +68,6 @@ let
>      PrivateMounts = true;
>      # System Call Filtering
>      SystemCallArchitectures = "native";
> -    SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @reboot @resources @setuid @swap";

Could you abstract over these long repeating strings in the form of a list like `[ "@clock" "@cpu-emulation" ... ]` and then use it like `SystemCallFilter = "~" + lib.concatStringsSep " " (systemCallsList ++ [ "@privileged" ]`? That would reduce redundancy and would make it easy to spot, which systemcalls are denied for a unit besides the base set.

Also could you please write a more specific commit message?
