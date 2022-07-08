From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd-tod: fix build
Date: Fri, 08 Jul 2022 14:59:52 +0000
Message-ID: <180253.rc916901373@nixpkgs.nixlore.dev>
In-Reply-To: <180253.patch.f4710680afea@nixpkgs.nixlore.dev>
References: <180253@nixpkgs.nixlore.dev> <180253.patch.f4710680afea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180253#discussion_r916901373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
> @@ -1,9 +1,10 @@
>  { fetchFromGitLab
> +, fetchpatch
>  , fprintd
>  , libfprint-tod
>  }:
>  
> -(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs:
> +(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs ({ patches ? [], postPatch ? "", ...}@oldAttrs:

```suggestion
(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs:
```
