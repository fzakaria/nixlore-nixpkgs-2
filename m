From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch python-gnupg to fix tests on aarch64
Date: Wed, 23 Dec 2020 02:00:18 +0000
Message-ID: <107418.rc547598195@nixpkgs.nixlore.dev>
In-Reply-To: <107418.patch.6e680ab28888@nixpkgs.nixlore.dev>
References: <107418@nixpkgs.nixlore.dev> <107418.patch.6e680ab28888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107418#discussion_r547598195
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
> @@ -9,8 +9,13 @@ buildPythonPackage rec {
>      sha256 = "3aa0884b3bd414652c2385b9df39e7b87272c2eca1b8fcc3089bc9e58652019a";
>    };
>  
> +  patches = [
> +    # TODO: Remove when https://bitbucket.org/vinay.sajip/python-gnupg/issues/143/pr-fix-tests-when-etc-foo-is-writable lands.
> +    ./fix_permission_denied_test.patch

```suggestion
    fetchpatch {
      url = "https://bitbucket.org/vinay.sajip/python-gnupg/commits/443fc58ed3ce5ea928d90c16d6cfac25e40c05ba/raw";
      sha256 = "1ppbg944227nj6yylhcxfr6bdrlhzripahmjh1a0c63vxzrcwg4m";
    }
```
