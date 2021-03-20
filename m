From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: Fix cross-compile regression from c99c499
Date: Sat, 20 Mar 2021 19:23:19 +0000
Message-ID: <117053.rc598149688@nixpkgs.nixlore.dev>
In-Reply-To: <117053.rc598149422@nixpkgs.nixlore.dev>
References: <117053@nixpkgs.nixlore.dev> <117053.rc598149422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117053#discussion_r598149688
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

Sure - I replicated what was there before since that was "known good" and the original PR mentioned it was a correct use-case, but I'll give it a shot with buildPackages
