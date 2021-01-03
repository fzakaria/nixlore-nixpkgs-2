From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Sun, 03 Jan 2021 17:23:27 +0000
Message-ID: <107838.rc551032117@nixpkgs.nixlore.dev>
In-Reply-To: <107838.rc551010458@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.rc551010458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r551032117
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -88,9 +88,8 @@ buildPythonPackage rec {
>                -e test_passthrough_requests
>    '';
>  
> -  # Disabling because of 20 failing tests due to https://github.com/spulec/moto/issues/2728
> -  # We should enable these as soon as possible again though. Note the issue
> -  # is unrelated to the docutils 0.16 bump.
> +  # Disabling because multiple tests still rely on boto, like

Even after the merge of `https://github.com/spulec/moto/pull/3503` upstream, many of the tests still `import boto` which is a bit unfortunate. I'll try to find at least a few that don't so we can enable a couple tests here.
