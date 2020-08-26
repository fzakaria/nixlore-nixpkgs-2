From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:05:10 +0000
Message-ID: <96315.rc477454420@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.e1a72d109516@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.e1a72d109516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477454420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/tools.nix b/pkgs/data/fonts/noto-fonts/tools.nix
> @@ -1,30 +1,58 @@
> [...]
> -  ];
> -
>    postPatch = ''
> -    sed -ie "s^join(_DATA_DIR_PATH,^join(\"$out/third_party/ucd\",^" nototools/unicode_data.py
> +    sed -i 's/use_scm_version=.*,/version="${version}",/' setup.py
>    '';
>  
> +  buildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools_scm ];
```
