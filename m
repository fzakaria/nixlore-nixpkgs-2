From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:14:23 +0000
Message-ID: <96315.rc477459794@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.f15f5ca925a2@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.f15f5ca925a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477459794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -1,38 +1,66 @@
> [...]
> +    reportlab
>    ];
>  
>    preCheck = ''
>      export LC_ALL="en_US.UTF-8"
>    '';
>  
> +  checkPhase = "pytest Tests fontTools";

```suggestion
  # avoid timing issues with timestamps
  checkPhase = ''
    pytest Tests fontTools -k 'not ttcompile_timestamp_calcs'
  '';
```
