From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.1.2
Date: Wed, 25 Jan 2023 23:18:04 +0000
Message-ID: <212680.rc1087279424@nixpkgs.nixlore.dev>
In-Reply-To: <212680.r1270265101@nixpkgs.nixlore.dev>
References: <212680@nixpkgs.nixlore.dev> <212680.r1270265101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212680#discussion_r1087279424
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
> @@ -21,23 +23,34 @@ buildPythonPackage rec {
> [...]
> -    ffmpeg-full
> +    pytestCheckHook
>    ];
>  
> -  checkPhase = ''
> -    ${python.interpreter} test/test.py
> -  '';
> +  pytestFlagsArray = [ "test/test.py" ];

```suggestion
  pytestFlagsArray = [
    "test/test.py"
  ];
```

The only non-expanded list otherwise.
