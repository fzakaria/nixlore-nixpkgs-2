From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 05 Jun 2020 02:44:14 +0000
Message-ID: <89453.rc435660345@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc435155530@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc435155530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r435660345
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

A few arguments against running this by default.
1) This is a lot more cpu expensive, it's longer to run and downloads everything twice.
2) I don't expect the upstream support will be very good compared to go. If go updates to a new version, I don't want that version updated blocked for everything by vend support.
3) This is a super weird thing to do. Almost no one else uses this program, and it's super fringe. I don't want nix users encountering too many differences from the normal go development tooling unless we actually need it. I know if I encountered bugs caused by this program when packaging a bog standard well behaved no c code go program that works with the standard tooling, I'd be mightily upset.
