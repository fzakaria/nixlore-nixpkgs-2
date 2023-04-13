From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 12:53:13 +0000
Message-ID: <201027.rc1165479006@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1165479006
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -1,36 +1,10 @@
> [...]
> -, bash
> -, curl
> -, unzip
> -, which
> -, xz
> +, llvmPackages_13
> +, cacert
> +, flutter

flutter and lib were the first two attrs already. 
I suggest.

```nix
{ flutter
, lib
, llvmPackages_13
, stdenvNoCC
, autoPatchelfHook
, nukeReferences
, cacert
}:
```
to minimize the diff
