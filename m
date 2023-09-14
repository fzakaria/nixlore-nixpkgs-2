From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 02:29:12 +0000
Message-ID: <254423.rc1325277055@nixpkgs.nixlore.dev>
In-Reply-To: <254423.rc1325205203@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev> <254423.rc1325205203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#discussion_r1325277055
X-GitHub-Login: yu-re-ka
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

Of the supported flavors (chromium, chromium-beta, ungoogled-chrome), the ungoogled-chrome channel would always be the most behind for practical reasons (porting the patches takes time).
So once ungoogled-chrome had advanced past a certain version, the expressions could be cleaned up to remove this version.

Now it is most likely the oldest supported electron version, because that is usually 4 versions behind stable (compared to ungoogled-chrome's 1-2).
I will think about implementing this again with some logic that selects the chromium version of the oldest electron version that we support.
