From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dicom2nifti: 2.3.0 -> 2.4.3
Date: Mon, 29 Aug 2022 20:29:05 +0000
Message-ID: <188536.rc957767543@nixpkgs.nixlore.dev>
In-Reply-To: <188536.rc957765892@nixpkgs.nixlore.dev>
References: <188536@nixpkgs.nixlore.dev> <188536.rc957765892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188536#discussion_r957767543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -13,21 +13,29 @@
> [...]
>  
> -  propagatedBuildInputs = [ nibabel numpy pydicom scipy setuptools ];
> +  propagatedBuildInputs = [ gdcm nibabel numpy pydicom scipy setuptools ];
>  
> -  checkInputs = [ nose gdcm ];
> -  checkPhase = "nosetests tests";
> +  # python-gdcm just builds the python interface provided by the "gdcm" package, so
> +  # we should be able to replace "python-gdcm" with "gdcm" but this doesn't work; maybe #84774?

yes, metadata is missing. Not sure how this is supposed to work.
```
$ ls result/lib/python3.10/site-packages/
 _gdcmswig.so   gdcm.py   gdcmswig.py
```
