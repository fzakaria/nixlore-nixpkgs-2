From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:07:53 +0000
Message-ID: <96315.rc477455905@nixpkgs.nixlore.dev>
In-Reply-To: <96315.r475688872@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.r475688872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477455905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontParts/default.nix b/pkgs/development/python-modules/fontParts/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    lxml          # fonttools[lxml] extra
> +    fs            # fonttools[ufo] extra
> +    defcon
> +    fontPens      # defcon[pens] extra
> +    fontMath
> +  ];
> +
> +  checkPhase = "python Lib/fontParts/fontshell/test.py";

to support alternate interpreters
```suggestion
  checkPhase = ''
    ${python.interpreter} Lib/fontParts/fontshell/test.py
  '';
```
