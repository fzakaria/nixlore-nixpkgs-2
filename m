From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:15:53 +0000
Message-ID: <156503.rc790784695@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790770272@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790770272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790784695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -470,6 +470,18 @@ rec {
>        nestedTypes.elemType = elemType;
>      };
>  
> +    unique = { message }: type: mkOptionType rec {

That would be an unnecessary breaking change for out-of-tree usage of the module system. `uniq` is an awful name anyway, so I'd rather just deprecate that at some point.
