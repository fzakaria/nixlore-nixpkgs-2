From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gitSVN,gitMinimal:_remove_appendToName_to_have_?= =?utf-8?q?a_consistent_package_n=E2=80=A6?=
Date: Mon, 28 Feb 2022 11:23:15 +0000
Message-ID: <161390.rc815798803@nixpkgs.nixlore.dev>
In-Reply-To: <161390.patch.00f402ac3b7a@nixpkgs.nixlore.dev>
References: <161390@nixpkgs.nixlore.dev> <161390.patch.00f402ac3b7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161390#discussion_r815798803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -32,7 +32,9 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  pname = "git";
> +  pname = "git"
> +  + lib.optionalString svnSupport "-with-svn"
> +  + lib.optionalString ( !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2 ) "-minimal";

```suggestion
    + lib.optionalString svnSupport "-with-svn"
    + lib.optionalString (!svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2) "-minimal";
```
