From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apptools: Enable more tests
Date: Thu, 28 Jul 2022 20:12:02 +0000
Message-ID: <182946.rc932628575@nixpkgs.nixlore.dev>
In-Reply-To: <182946.patch.ab3502d4f0a3@nixpkgs.nixlore.dev>
References: <182946@nixpkgs.nixlore.dev> <182946.patch.ab3502d4f0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182946#discussion_r932628575
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -26,11 +26,20 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> +    # python310: Fix tests
> +    # https://github.com/enthought/apptools/issues/303
> +    (fetchpatch {
> +      url = "https://github.com/enthought/apptools/commit/0d65869701b3bab49d253c5489002664316b32fb.patch";

https://github.com/enthought/apptools/commit/10fb73916124f7ae7edf6c6688a05ad95678488f is the commit that actually made it into upstream - think they probably did a rebase-merge of the PR.
