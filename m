From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Mon, 20 Sep 2021 13:05:13 +0000
Message-ID: <138641.rc712147268@nixpkgs.nixlore.dev>
In-Reply-To: <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev> <138641.patch.280e7b93bef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#discussion_r712147268
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -97,4 +120,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ehmry fpletz globin ];
>      platforms = platforms.unix;
>    };
> -}
> +} // (if !withDNSTAP then {} else {
> +  PROTOC_C = "${protobufc}/bin/protoc-c";
> +}))

I'd probably fold this in.  Either with `lib.optionalString` or a `= if foo then bar else null;` (true no-op)
