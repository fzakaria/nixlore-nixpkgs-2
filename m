From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Sun, 27 Dec 2020 01:32:00 +0000
Message-ID: <97101.rc549050935@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r549050935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -26,8 +29,16 @@ buildPythonPackage rec {
> [...]
> +  buildInputs = [ ncurses libintl ]
> +  ++ (if !stdenv.isDarwin
> +  then
> +    [ wxGTK.gtk ]
> +  else
> +    with darwin.apple_sdk.frameworks;
> +    [ IOKit Carbon Cocoa AudioToolbox OpenGL CoreFoundation ]
> +  );

```suggestion
  ++ (if stdenv.isDarwin
  then
    with darwin.apple_sdk.frameworks;
    [ IOKit Carbon Cocoa AudioToolbox OpenGL CoreFoundation ]
  else
    [ wxGTK.gtk ]
  );
```
