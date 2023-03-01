From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: Fix build on Darwin
Date: Wed, 01 Mar 2023 07:13:35 +0000
Message-ID: <216982.rc1121251729@nixpkgs.nixlore.dev>
In-Reply-To: <216982.patch.23c58893126d@nixpkgs.nixlore.dev>
References: <216982@nixpkgs.nixlore.dev> <216982.patch.23c58893126d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216982#discussion_r1121251729
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
>  
>    NIX_CFLAGS_COMPILE = [
>      "-O3"
> -    # Needed with GCC 12
> +  ] ++ lib.optional stdenv.cc.isGNU [

```suggestion
  ] ++ lib.optionals stdenv.cc.isGNU [
```

Also, please rebase.
