From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: change doCheck default to true
Date: Tue, 04 Aug 2020 06:54:44 +0000
Message-ID: <94632.rc464837892@nixpkgs.nixlore.dev>
In-Reply-To: <94632.rc464825303@nixpkgs.nixlore.dev>
References: <94632@nixpkgs.nixlore.dev> <94632.rc464825303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94632#discussion_r464837892
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "05vnysr5r3hbayss1pyifgp989kjw81h95iack8ady62k6ys5njl";
>  
> +  doCheck = false;

Currently it's barely used and doesn't get mentioned during PR reviews.

Making this opt out (same as `buildRustPackage`) will be better long term.

> I am asking because this will also affect out-of-tree packages.

Yeah, I think now is a good time to do this with `vendorSha` changes also affecting those packages.
