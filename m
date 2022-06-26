From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sun, 26 Jun 2022 22:54:15 +0000
Message-ID: <179159.rc906881734@nixpkgs.nixlore.dev>
In-Reply-To: <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r906881734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -65,7 +64,7 @@ buildPythonPackage rec {
>  
>    passthru.optional-dependencies = {
>      brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
> -    secure = [ certifi cryptography idna pyopenssl ];
> +    secure = [ certifi cryptography idna ];

Do we have any we can link in urllib3 that mentions that pyopenssl is not required? If so we should link that here that pyopenssl is not added back later.

Would https://urllib3.readthedocs.io/en/stable/reference/contrib/pyopenssl.html be a good link?
