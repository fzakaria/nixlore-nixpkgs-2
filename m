From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.okta: 2.9.2 -> 2.9.3
Date: Tue, 29 Aug 2023 06:48:34 +0000
Message-ID: <251803.rc1308288474@nixpkgs.nixlore.dev>
In-Reply-To: <251803.patch.2e491a0e7f3b@nixpkgs.nixlore.dev>
References: <251803@nixpkgs.nixlore.dev> <251803.patch.2e491a0e7f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251803#discussion_r1308288474
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
> @@ -20,20 +20,30 @@
>  , yarl
>  }:
>  
> +let
> +  aenum_fixed = aenum.overridePythonAttrs (oldAttrs: rec {

Overriding in `python-modules` should not be done. The proper fix would be to get support for `aenum` > 3.1.11 in `okta`.

https://github.com/okta/okta-sdk-python/issues/368
