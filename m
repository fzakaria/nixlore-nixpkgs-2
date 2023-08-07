From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Mon, 07 Aug 2023 11:57:53 +0000
Message-ID: <247527.rc1285767527@nixpkgs.nixlore.dev>
In-Reply-To: <247527.patch.9dcecbdb3198@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.patch.9dcecbdb3198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1285767527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -7,41 +7,34 @@
> [...]
>  in
>  
> -fetchurl ((
> -  if (pname != "" && version != "") then
> -    {
> -      name = "${pname}-${version}";
> -      inherit pname version;
> -    }

I think this is a behavior change... we should probably `lib.warnIf (pname!=null && version!=null)` for a release cycle before deleting this.
