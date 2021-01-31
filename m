From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libschrift: 0.9.1 -> 0.10.0
Date: Sun, 31 Jan 2021 23:19:45 +0000
Message-ID: <111152.rc567501103@nixpkgs.nixlore.dev>
In-Reply-To: <111152.patch.9102e70bb8a8@nixpkgs.nixlore.dev>
References: <111152@nixpkgs.nixlore.dev> <111152.patch.9102e70bb8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111152#discussion_r567501103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libschrift/default.nix b/pkgs/development/libraries/libschrift/default.nix
> @@ -1,16 +1,22 @@
> [...]
> -    rev = "c6d20460d6e602e8829d3a227fd7be4c4c3cda86";
> -    hash = "sha256-BuTmWaWFZ0DXujlbhbmK3Woit8fR9F4DWmKszHX6gOI=";
> +    rev = "c207585486b3e78ec5506f55f5d56178f421a53c";
> +    sha256 = "13qrplsi2a53s84giwnzqmn0zbslyaagvjn89wsn9fd90m2v2bs1";
>    };
>  
> +  # fix a compilation failure related to darwin integers, remove at next release
> +  patches = lib.optional stdenv.isDarwin (fetchpatch {

Sorry for another roundtrip but could we apply this patch to all platforms? Otherwise you or someone else might miss removing it.

```suggestion
  patches = (fetchpatch {
```
