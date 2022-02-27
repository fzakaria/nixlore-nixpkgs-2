From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: fix tests
Date: Sun, 27 Feb 2022 08:59:08 +0000
Message-ID: <161740.rc815408687@nixpkgs.nixlore.dev>
In-Reply-To: <161740.patch.05d0d0996d3d@nixpkgs.nixlore.dev>
References: <161740@nixpkgs.nixlore.dev> <161740.patch.05d0d0996d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161740#discussion_r815408687
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -19,11 +21,15 @@ buildPythonPackage rec {
> [...]
> +    cacert
>    ];
>  
>    disabledTests = [
>      # dns.exception.SyntaxError: protocol not found
>      "test_misc_good_WKS_text"
> +    # fails if IPv6 isn't available
> +    "test_resolver_override"

Is this a darwin-only fix? I would have thought the build sandbox would prevent host IPv6 setup from being visible to the build?
