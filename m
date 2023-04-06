From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable tests if cross
Date: Thu, 06 Apr 2023 05:07:18 +0000
Message-ID: <224903.rc1159286712@nixpkgs.nixlore.dev>
In-Reply-To: <224903.patch.abab00a89c60@nixpkgs.nixlore.dev>
References: <224903@nixpkgs.nixlore.dev> <224903.patch.abab00a89c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903#discussion_r1159286712
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -4,6 +4,9 @@
>  , sqlite, glib, texlive, libintl, libseccomp
>  , file, librsvg
>  , gtk-mac-integration
> +, syncTexSupport ? stdenv.buildPlatform.canExecute stdenv.hostPlatform  # does not cross compile
> +, manpageSupport ? stdenv.buildPlatform.canExecute stdenv.hostPlatform

```suggestion
, manpageSupport ? true
```
Since the manpages also cross-compile (now that we take sphinx from buildPackages), there isn't really a reason not to include them in the cross build by default, is there?
