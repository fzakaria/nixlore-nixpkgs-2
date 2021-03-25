From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Thu, 25 Mar 2021 10:50:03 +0000
Message-ID: <116953.c806549523@nixpkgs.nixlore.dev>
In-Reply-To: <116953@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#issuecomment-806549523
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built [lukaskj/haxe-example](https://github.com/lukaskj/haxe-example) targets "cpp", "cs", "java" and "executable" (neko) on Haxe 4.2. All build results ran fine, either on their own or under their respective runtime.

Locally packaged [haxeui/hxWidgets](https://github.com/haxeui/hxWidgets) + dependencies, built one of its sample GUI projects on Haxe 4.2 and 3.4 (this PR) and 3.4 (current master). All build results ran fine.

  (Used overlay for & screenshot of hxWidgets here)
```nix
self: super: rec {

  haxePackages = super.haxePackages // {
    hscript = super.haxePackages.buildHaxeLib rec {
      libname = "hscript";
      version = "2.4.0";
      sha256 = "0qdxgqb75j1v125l9xavs1d32wwzi60rhfymngdhjqhdvq72bhxx";
      meta.description = "Haxe Script is a scripting engine for a subset of the Haxe language";
    };
    hxWidgets = super.haxePackages.buildHaxeLib rec {
      libname = "hxWidgets";
      version = "1.7.2";
      sha256 = "1ki90m2qqyqmcmwd97id4ck9rr25dvdlnmfp53bg8prcyg41wbgf";
      meta.description = "Haxe externs (and wrappers) for wxWidgets";
      propagatedBuildInputs = with super; [ wxGTK31 libGL ];
    };
  };

  haxetest = super.callPackage (

{ stdenv
, haxe, haxePackages
}:

stdenv.mkDerivation rec {
  pname = "haxetest";
  version = "irrelevant";
  
  src = haxePackages.hxWidgets.src;
  
  nativeBuildInputs = [ haxe ] ++ (with haxePackages; [ hxcpp hscript hxWidgets ]);
  
  buildPhase = "cd samples/00-Showcase && haxe build.hxml";
  
  installPhase = ''
    install -Dm755 bin/Main $out/bin/00-Showcase
  '';
}
 
  ) { };
}
```
![grafik](https://user-images.githubusercontent.com/23431373/112451410-c1514f00-8d55-11eb-8dd7-496f16774137.png)

LGTM.
