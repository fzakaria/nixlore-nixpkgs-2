From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 00:31:18 +0000
Message-ID: <254423.rc1325205203@nixpkgs.nixlore.dev>
In-Reply-To: <254423.patch.67b11b8eeaf8@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev> <254423.patch.67b11b8eeaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#discussion_r1325205203
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -28,14 +29,12 @@ let
> [...]
>    warnObsoleteVersionConditional = min-version: result:
> -    let ungoogled-version = (import ./upstream-info.nix).ungoogled-chromium.version;
> +    let min-supported-version = "114";
>      in lib.warnIf
> -         (lib.versionAtLeast ungoogled-version min-version)
> -         "chromium: ungoogled version ${ungoogled-version} is newer than a conditional bounded at ${min-version}. You can safely delete it."
> +         (lib.versionAtLeast min-supported-version min-version)
> +         "chromium: min-supported-version is newer than a conditional bounded at ${min-version}"

Is it just me, or was the before case quite odd? I.e., why was it ever referring to ungoogled specifically in an otherwise-generic fn?

Not caused by the change, but it’s unexpected that the param to this is `min-version` but on ln45 below it is passing `upto-version`, which seems to be the opposite.
