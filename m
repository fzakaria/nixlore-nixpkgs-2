From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: use nixpkgs' fmt instead of bundled one
Date: Thu, 10 Dec 2020 14:03:29 +0000
Message-ID: <106480.rc540193097@nixpkgs.nixlore.dev>
In-Reply-To: <106480.patch.d98fae8072b7@nixpkgs.nixlore.dev>
References: <106480@nixpkgs.nixlore.dev> <106480.patch.d98fae8072b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106480#discussion_r540193097
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -42,11 +42,11 @@ stdenv.mkDerivation rec {
>    # the qt mkDerivation - the latter forcibly overrides this.
>    cmakeBuildType = "MinSizeRel";
>  
> -  meta = {
> +  meta = with stdenv.lib {

```suggestion
  meta = with stdenv.lib; {
```
Syntax error prevents the PR from evaluating.
