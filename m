From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: patch for CVE-2022-0905, CVE-2022-1058
Date: Thu, 07 Apr 2022 19:57:50 +0000
Message-ID: <167142.rc845515186@nixpkgs.nixlore.dev>
In-Reply-To: <167142.patch.71f5fb144229@nixpkgs.nixlore.dev>
References: <167142@nixpkgs.nixlore.dev> <167142.patch.71f5fb144229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167142#discussion_r845515186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -33,6 +34,16 @@ buildGoPackage rec {
>  
>    patches = [
>      ./static-root-path.patch
> +    # CVE-2022-0905
> +    (fetchpatch {
> +      url = "https://github.com/go-gitea/gitea/commit/1314f38b59748397b3429fb9bc9f9d6bac85d2f2.patch";

```suggestion
      name = "CVE-2022-0905.patch"
      url = "https://github.com/go-gitea/gitea/commit/1314f38b59748397b3429fb9bc9f9d6bac85d2f2.patch";
```

This will allow some automated tools to detect that this issue has been fixed in this package.
