From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-doc: remove Python overrides
Date: Sat, 25 Feb 2023 20:31:32 +0000
Message-ID: <218315.rc1117975196@nixpkgs.nixlore.dev>
In-Reply-To: <218315.rc1117972198@nixpkgs.nixlore.dev>
References: <218315@nixpkgs.nixlore.dev> <218315.rc1117972198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218315#discussion_r1117975196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
> @@ -10,35 +10,6 @@
>  , which
>  }:
>  
> -let
> -  py = python3.override {
> -    packageOverrides = final: prev: rec {
> -      docutils_old = prev.docutils.overridePythonAttrs (oldAttrs: rec {

I did this on purpose to prevent many hundred rebuilds while doing local testing but at the time we didn't have the check in place that caught this now.
