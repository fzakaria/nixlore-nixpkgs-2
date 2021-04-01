From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:55:58 +0000
Message-ID: <118269.rc605878221@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.8e71a4574f21@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.8e71a4574f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605878221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/moosefs/default.nix b/pkgs/tools/filesystems/moosefs/default.nix
> @@ -24,14 +24,30 @@ stdenv.mkDerivation rec {
>    buildInputs =
>      [ fuse libpcap zlib python ];
>  
> +  buildFlags = lib.optional stdenv.isDarwin "CPPFLAGS=-UHAVE_STRUCT_STAT_ST_BIRTHTIME";

```suggestion
  buildFlags = lib.optional stdenv.isDarwin [ "CPPFLAGS=-UHAVE_STRUCT_STAT_ST_BIRTHTIME" ];
```
