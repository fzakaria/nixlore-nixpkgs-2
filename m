From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-tools: fix build
Date: Mon, 01 Aug 2022 11:16:04 +0000
Message-ID: <184326.rc934414633@nixpkgs.nixlore.dev>
In-Reply-To: <184326.rc934371983@nixpkgs.nixlore.dev>
References: <184326@nixpkgs.nixlore.dev> <184326.rc934371983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184326#discussion_r934414633
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -25,11 +26,14 @@ buildPythonPackage rec {
>      hash = "sha256-Oeiu5GVEbgInjYDb69QyXR3YYzJI9DITxzol9Y59ilU=";
>    };
>  
> +  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];

It looks like the patch should be changed to catch both exceptions then.
