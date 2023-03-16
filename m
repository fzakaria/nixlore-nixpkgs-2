From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: fix disabledTestPaths in darwin
Date: Thu, 16 Mar 2023 16:26:59 +0000
Message-ID: <221506.rc1139008060@nixpkgs.nixlore.dev>
In-Reply-To: <221506.patch.f82c2fb2da5f@nixpkgs.nixlore.dev>
References: <221506@nixpkgs.nixlore.dev> <221506.patch.f82c2fb2da5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221506#discussion_r1139008060
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
> @@ -46,7 +46,8 @@ buildPythonPackage rec {
>    ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    # tests/test_pane.py:113: AssertionError
    "test_capture_pane_start"
  ];
```
