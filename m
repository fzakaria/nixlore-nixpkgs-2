From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: use upstream icon for darwin
Date: Fri, 02 Jun 2023 23:04:29 +0000
Message-ID: <235435.rc1214937040@nixpkgs.nixlore.dev>
In-Reply-To: <235435.rc1213698551@nixpkgs.nixlore.dev>
References: <235435@nixpkgs.nixlore.dev> <235435.rc1213698551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235435#discussion_r1214937040
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
>      mimeTypes = [ "x-scheme-handler/element" ];
>    };
>  
> +  postFixup = lib.optional stdenv.isDarwin ''

`optional` outputs a list: https://noogle.dev/?selected=%22lib.lists.optional%22&term=%22optional%22

I think it works because if `postFixup` is a list, the items of the list get concatenated together (probably with a `\n` character).
