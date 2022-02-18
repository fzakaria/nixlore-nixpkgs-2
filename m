From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 21:07:30 +0000
Message-ID: <160441.rc810340556@nixpkgs.nixlore.dev>
In-Reply-To: <160441.rc810157538@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev> <160441.rc810157538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#discussion_r810340556
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace "'imgcat'," "" \
> +      --replace "'matplotlib'," "" \
> +      --replace "'psutil'," "" \
> +      --replace "'sklearn'," "" \
> +      --replace "'webdataset'," ""
> +  '';
> +
> +  buildInputs = [ pkgconfig libjpeg ];

Moving `pkgconfig` into `nativeBuildInputs` doesn't work unfortunately:
```
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 30, in <module>
    extension_kwargs = pkgconfig('opencv4', extension_kwargs)
  File "setup.py", line 18, in pkgconfig
    raise Exception()
Exception
builder for '/nix/store/zsvvs4ispid5s6viwnpvcfl12p3hmzvl-python3.9-ffcv-0.0.3.drv' failed with exit code 1
```
