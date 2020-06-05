From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 05 Jun 2020 02:51:34 +0000
Message-ID: <89453.rc435662077@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc435155530@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc435155530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r435662077
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -20,6 +20,8 @@
>  , vendorSha256 ? null
>  # Whether to delete the vendor folder supplied with the source.
>  , deleteVendor ? false
> +# Whether to use the vend tool to regenerate the vendor directory.
> +, useVend ? false

useVend -> runVend. The key is to make sure that reading the option conveys we're running a pgroam to a user. vendorFull makes this sound like some supported thing, rather than a weird program that helps in a couple of corner cases.
