From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: fix darwin intel build
Date: Thu, 25 May 2023 22:08:09 +0000
Message-ID: <233597.rc1206047676@nixpkgs.nixlore.dev>
In-Reply-To: <233597.patch.ab391719c222@nixpkgs.nixlore.dev>
References: <233597@nixpkgs.nixlore.dev> <233597.patch.ab391719c222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233597#discussion_r1206047676
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>    buildInputs = [ gettext gnutls nettle libxcrypt ]
>      ++ lib.optionals stdenv.isDarwin [ libiconv ApplicationServices ];
>  
> +  preBuild = lib.optionalString (stdenv.isDarwin) ''

```suggestion
  preBuild = lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11") ''
```
