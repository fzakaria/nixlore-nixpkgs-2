From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Tue, 29 Sep 2020 12:53:41 +0000
Message-ID: <99076.rc496691691@nixpkgs.nixlore.dev>
In-Reply-To: <99076.patch.9ecd266e92b8@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev> <99076.patch.9ecd266e92b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#discussion_r496691691
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -14,6 +14,12 @@ python3Packages.buildPythonApplication rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [(fetchpatch {

please add a comment as to when this can be removed.
```suggestion
  patches = [
    # merged to master, remove next version bump
    (fetchpatch {
```
