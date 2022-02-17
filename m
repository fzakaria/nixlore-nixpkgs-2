From: "shanoaice" <shanoaice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Thu, 17 Feb 2022 13:02:02 +0000
Message-ID: <158554.rc809024063@nixpkgs.nixlore.dev>
In-Reply-To: <158554.rc808964812@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.rc808964812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r809024063
X-GitHub-Login: shanoaice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, v2ray
> +, v2ray-geoip
> +, v2ray-domain-list-community
> +, symlinkJoin
> +}:
> +let
> +  pname = "v2raya";
> +  version = "unstable-2022-02-06";

The `yarn.lock` file in the latest release contains some references outside the regular repository (registry.npm.com / registry.yarnpkg.com) which causes problems in yarn2nix. This unstable version contains a small fix that replaces these URLs. It also contains a minor bug fix related to the v2ray icon not being properly loaded in the WebUI. All these two fixes are considered too minor to have a separate release for them.
