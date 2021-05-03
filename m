From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 19:56:41 +0000
Message-ID: <120440.rc625329746@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc625321308@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc625321308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625329746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -3,78 +3,153 @@
> [...]
> +    warnings = optional (versionOlder config.system.stateVersion "17.09") ''
> +      The configuration and storage formats of Radicale might be incompatible
> +      with the newest version.  Upgrade instructions can be found on
> +      https://radicale.org/2.1.html#documentation/migration-from-1xx-to-2xx.
> +    '' ++ optional (versionOlder config.system.stateVersion "20.09") ''
> +      The configuration format of Radicale might be incompatible with the
> +      newest version.  Upgrade instructions can be found on
> +      https://github.com/Kozea/Radicale/blob/3.0.6/NEWS.md#upgrade-checklist.

Unfortunately it had to be reverted, but https://github.com/NixOS/nixpkgs/pull/97023 would've added a general way to suppress warnings and assertions
