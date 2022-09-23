From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add muldefs to ldFlags, and fix GHC targetPrefix on android
Date: Fri, 23 Sep 2022 19:05:56 +0000
Message-ID: <192633.rc978987598@nixpkgs.nixlore.dev>
In-Reply-To: <192633.rc978983442@nixpkgs.nixlore.dev>
References: <192633@nixpkgs.nixlore.dev> <192633.rc978983442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192633#discussion_r978987598
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -60,6 +61,7 @@ rec {
>      nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
>      propagatedBuildInputs = [ androidndk ];
>      passthru = {
> +      targetPrefix = prefix;

Could we not just set this to
```
targetPrefix = targetConfig + "-";
```
