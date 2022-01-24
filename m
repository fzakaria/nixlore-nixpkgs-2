From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:33:31 +0000
Message-ID: <156503.rc790801311@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790757064@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790757064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790801311
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -134,6 +134,12 @@ rec {
>        throw "The unique option `${showOption loc}' is defined multiple times. Definition values:${showDefs defs}"
>      else (head defs).value;
>  
> +  mergeUniqueOption = { message }: loc: defs:

Same as below, I think we could at least do `mergeOneOption = mergeUniqueOption { message = ""; }` to avoid duplicated code.

Also not sure I agree about requiring a more detailed error message. Why here in particular?
