From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: use upstream icon for darwin
Date: Thu, 01 Jun 2023 21:26:57 +0000
Message-ID: <235435.rc1213698551@nixpkgs.nixlore.dev>
In-Reply-To: <235435.patch.f8ddd524cb94@nixpkgs.nixlore.dev>
References: <235435@nixpkgs.nixlore.dev> <235435.patch.f8ddd524cb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235435#discussion_r1213698551
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
>      mimeTypes = [ "x-scheme-handler/element" ];
>    };
>  
> +  postFixup = lib.optional stdenv.isDarwin ''

```suggestion
  postFixup = lib.optionalString stdenv.isDarwin ''
```
