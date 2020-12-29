From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: unbreak
Date: Tue, 29 Dec 2020 14:39:05 +0000
Message-ID: <107864.rc549728165@nixpkgs.nixlore.dev>
In-Reply-To: <107864.patch.8b031aab25b3@nixpkgs.nixlore.dev>
References: <107864@nixpkgs.nixlore.dev> <107864.patch.8b031aab25b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107864#discussion_r549728165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -21,11 +32,14 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy pillow ];
>  
> -  checkInputs = [ pytest pytestrunner pytestCheckHook ];
> -  disabledTests = [ "test_invalid_bit_depth_raises" ];
> -  # harmless failure; see https://github.com/pydicom/pydicom/issues/1119
> +  checkInputs = [ pytestCheckHook pydicom-data ];
> +  disabledTests = [

```suggestion´

  disabledTests = [
```
