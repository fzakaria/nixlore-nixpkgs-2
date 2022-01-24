From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:11:34 +0000
Message-ID: <156503.rc790780421@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790757064@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790757064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790780421
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -134,6 +134,12 @@ rec {
>        throw "The unique option `${showOption loc}' is defined multiple times. Definition values:${showDefs defs}"
>      else (head defs).value;
>  
> +  mergeUniqueOption = { message }: loc: defs:

`mergeOneOption` is a public `lib` function with a bad name.

I'm not making the message optional, because it seems like a good idea to require it.
