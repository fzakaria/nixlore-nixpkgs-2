From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 19:41:28 +0000
Message-ID: <120440.rc625321308@nixpkgs.nixlore.dev>
In-Reply-To: <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625321308
X-GitHub-Login: dotlambda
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

I'm looking for a way to make it possible to suppress these warnings. Does someone know something better than setting the default `package` to `null`?
