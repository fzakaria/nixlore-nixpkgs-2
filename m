From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magic-wormhole: fix tests in darwin sandbox
Date: Fri, 01 Sep 2023 14:12:24 +0000
Message-ID: <252488.rc1313082133@nixpkgs.nixlore.dev>
In-Reply-To: <252488.rc1313012212@nixpkgs.nixlore.dev>
References: <252488@nixpkgs.nixlore.dev> <252488.rc1313012212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252488#discussion_r1313082133
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix b/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
> @@ -48,6 +49,12 @@ buildPythonPackage rec {
>      twisted
>    ];
>  
> +  # Fails in Darwin's sandbox

I got inspired to do it this way from the `python3Packages.twisted` nix configuration.
https://github.com/NixOS/nixpkgs/blob/9870f334cbf2f822d273eba1cd05ef061d21d46a/pkgs/development/python-modules/twisted/default.nix#L104-L151
Since it's also using the `twisted.trial` framework.
