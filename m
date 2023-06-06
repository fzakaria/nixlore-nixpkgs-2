From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Tue, 06 Jun 2023 14:20:58 +0000
Message-ID: <235859.rc1219746777@nixpkgs.nixlore.dev>
In-Reply-To: <235859.rc1217615884@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.rc1217615884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1219746777
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -74,7 +72,7 @@
>  , WebKit
>  
>  # Boolean flags
> -, nativeComp ? true
> +, withNativeCompilation ? true

Perhaps something along these lines would be nice:

```Suggestion
, nativeComp ? null
, withNativeCompilation ? if nativeComp != null then lib.warn "nativeComp option is deprecated, use withNativeCompilation instead" nativeComp else true
```
