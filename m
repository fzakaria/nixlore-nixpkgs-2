From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sage: Black canvas output when using threejs viewer in jupyter notebook
Date: Thu, 08 Apr 2021 11:37:10 +0000
Message-ID: <118806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118806
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On 3d1a7716d7f1fccbd7d30ab3b2ed3db831f43bde, the following issue happens:
The exact same issue as can be found on this arch forum post: https://bbs.archlinux.org/viewtopic.php?id=263728

I tried the same thing on master (5db7e33f1d642852764ce0f756b98cff09cad23f) where I got this instead: `current backend does not support offline threejs graphics`

I did try fixing it by packaging https://github.com/sagemath/threejs-sage , but I could not fix it yet, and the iterations are quite slow due to having to recompile sage-lib all the time. 

My changes are: using `three-sage = callPackage ./threejs-sage.nix {};` instead of the nodePackages.threejs package.
And the following (not yet cleaned up) threejs-sage.nix file:

```
{ stdenv, fetchFromGitHub }:

stdenv.mkDerivation rec {
  name = "threejs-sage-${version}";
  version = "r127";

  src = fetchFromGitHub {
    owner = "sagemath";
    repo = "threejs-sage";
    rev = version;
    sha256 = "sha256:09ks57jl825kis94fwml57g36v3b5l8vk1wd8y61k2f0d6pb5901";
  };
  
  installPhase = ''
    mkdir -p $out/lib/node_modules/three

    cp -r build $out/lib/node_modules/three
    ln -s $out/lib/node_modules/three/build/three.min.js $out/lib/node_modules/three/build/three.js
  '';
}
```

Just helping somehow decouple the js lib from the sage-lib build would be really helpful.


**To Reproduce**
Steps to reproduce the behavior:
1. start `sage -n jupyter`
2. do something with 3d graphics, eg: 
 ```
 y=var("y")
plot3d(x^2+y^2, (x,-1,1), (y,-1,1))
```

**Expected behavior**
The 3d plot of the given function in a threejs canvas.



@timokau 
@omasanori 
@collares

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118806
