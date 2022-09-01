From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python[23]Packages:_propagate_overrides_of_pyth?= =?utf-8?q?on[23]_to_python[23]Pa=E2=80=A6?=
Date: Thu, 01 Sep 2022 03:48:08 +0000
Message-ID: <189110.rc960193193@nixpkgs.nixlore.dev>
In-Reply-To: <189110.patch.9432cb5194dd@nixpkgs.nixlore.dev>
References: <189110@nixpkgs.nixlore.dev> <189110.patch.9432cb5194dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189110#discussion_r960193193
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15076,8 +15076,8 @@ with pkgs;
>    python3 = python310;
>  
>    # pythonPackages further below, but assigned here because they need to be in sync
> -  python2Packages = dontRecurseIntoAttrs python27Packages;
> -  python3Packages = dontRecurseIntoAttrs python310Packages;
> +  python2Packages = dontRecurseIntoAttrs python27.pkgs;
> +  python3Packages = dontRecurseIntoAttrs python310.pkgs;

```suggestion
  python2Packages = dontRecurseIntoAttrs python2.pkgs;
  python3Packages = dontRecurseIntoAttrs python3.pkgs;
```
