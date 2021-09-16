From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.7 -> 6.8
Date: Thu, 16 Sep 2021 19:39:41 +0000
Message-ID: <138063.rc710422123@nixpkgs.nixlore.dev>
In-Reply-To: <138063.patch.1165533fc3f5@nixpkgs.nixlore.dev>
References: <138063@nixpkgs.nixlore.dev> <138063.patch.1165533fc3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138063#discussion_r710422123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -54,6 +54,12 @@ stdenv.mkDerivation {
>      && !stdenv.isDarwin
>      && !stdenv.isSunOS; # flaky
>  
> +  checkFlagsArray = [
> +      # Test is known to fail on various locales on texinfo-6.8:
> +      #   https://lists.gnu.org/r/bug-texinfo/2021-07/msg00012.html
> +      "XFAIL_TESTS=test_scripts/layout_formatting_fr_icons.sh"

```suggestion
    # Test is known to fail on various locales on texinfo-6.8:
    #   https://lists.gnu.org/r/bug-texinfo/2021-07/msg00012.html
    "XFAIL_TESTS=test_scripts/layout_formatting_fr_icons.sh"
```
