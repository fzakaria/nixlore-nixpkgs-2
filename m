From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: Fix cross-compile regression from c99c499
Date: Sat, 20 Mar 2021 19:34:14 +0000
Message-ID: <117053.rc598150798@nixpkgs.nixlore.dev>
In-Reply-To: <117053.rc598149422@nixpkgs.nixlore.dev>
References: <117053@nixpkgs.nixlore.dev> <117053.rc598149422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117053#discussion_r598150798
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -8,6 +8,9 @@
>  }:
>  
>  { lib, stdenv
> +# This *is* correct, though unusual. as a way of getting krb5-config from the
> +# pacakge without splicing See: https://github.com/NixOS/nixpkgs/pull/107606

Running with "buildPackages" instead of "pkgs" fails with the same error as the unpatched version. I'll admit that I'm new to the whole cross compiling on nix business, so I don't quite understand why.
