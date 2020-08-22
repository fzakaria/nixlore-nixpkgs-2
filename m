From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: fixup musl support
Date: Sat, 22 Aug 2020 20:52:44 +0000
Message-ID: <96012.rc475137384@nixpkgs.nixlore.dev>
In-Reply-To: <96012.patch.983967cdf414@nixpkgs.nixlore.dev>
References: <96012@nixpkgs.nixlore.dev> <96012.patch.983967cdf414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96012#discussion_r475137384
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -12,12 +12,15 @@ stdenv.mkDerivation rec {
>    buildInputs = [ zlib kmod which ];
>  
>    makeFlags = [
> -    "SHARED=yes"

```suggestion
    "SHARED=${if (!stdenv.hostPlatform.isMusl) then "yes" else "no"}"
```
