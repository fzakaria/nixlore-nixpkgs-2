From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Tue, 12 Jan 2021 22:36:38 +0000
Message-ID: <97101.rc556142503@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.bb2879d59391@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.bb2879d59391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r556142503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -10,19 +10,24 @@ buildPythonApplication rec {
> [...]
> -  ];
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [ billiard gnureadline ];
>  
>    # No tests
>    doCheck = false;
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
