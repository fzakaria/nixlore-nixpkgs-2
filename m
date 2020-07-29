From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Wed, 29 Jul 2020 21:37:27 +0000
Message-ID: <93702.rc462604518@nixpkgs.nixlore.dev>
In-Reply-To: <93702.patch.ffd18cc1b19f@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev> <93702.patch.ffd18cc1b19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#discussion_r462604518
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -49,39 +51,27 @@ in {
> [...]
> -
>        rules = mkOption {
>          type = types.nullOr types.lines;
>          default = null;
>          example = ''
>            allow with-interface equals { 08:*:* }
>          '';
>          description = ''

I find this description to be a little bit confusing, and I know what you are trying to do. Maybe we can reword this to simplify the intention of nixos managed rules which are immutable vs user managed "dynamic" rules via IPC.
