From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Sun, 08 Oct 2023 06:15:06 +0000
Message-ID: <257792.c1751933671@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1751933671
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solving conflict
```
diff --cc pkgs/development/python-modules/django-redis/default.nix
index 63a3519eb745,4036e345a475..000000000000
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@@ -30,8 -30,8 +30,16 @@@ buildPythonPackage 
    src = fetchFromGitHub {
      owner = "jazzband";
      repo = "django-redis";
++<<<<<<< HEAD
 +    rev = "refs/tags/${version}";
 +    hash = "sha256-eX9rUUvpkRrkZ82YalWn8s9DTw6nsbGzi1A6ibRoQGw=";
++||||||| 5103716b448a
++    rev = version;
++    hash = "sha256-eX9rUUvpkRrkZ82YalWn8s9DTw6nsbGzi1A6ibRoQGw=";
++=======
+     rev = version;
+     hash = "sha256-m7z3c7My24vrSSnyfDQ/LlWhy7pV4U0L8LATMvkfczc=";
++>>>>>>> origin/master
    };
  
    postPatch = ''
diff --cc pkgs/development/python-modules/einops/default.nix
index 14e8b5ec9c6d,03c67d7ce527..000000000000
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@@ -3,12 -3,9 +3,25 @@@
  , chainer
  , fetchFromGitHub
  , hatchling
++<<<<<<< HEAD
 +, jupyter
++||||||| 5103716b448a
++, jupyter
++, keras
++  #, mxnet
++=======
++>>>>>>> origin/master
  , nbconvert
++<<<<<<< HEAD
++, nbformat
++||||||| 5103716b448a
 +, nbformat
++, nose
++=======
++>>>>>>> origin/master
  , numpy
  , parameterized
 +, pillow
  , pytestCheckHook
  , pythonOlder
  }:
@@@ -31,12 -28,9 +44,25 @@@ buildPythonPackage rec 
  
    nativeCheckInputs = [
      chainer
++<<<<<<< HEAD
 +    jupyter
++||||||| 5103716b448a
++    jupyter
++    keras
++    # mxnet (has issues with some CPUs, segfault)
++=======
++>>>>>>> origin/master
      nbconvert
++<<<<<<< HEAD
++    nbformat
++||||||| 5103716b448a
 +    nbformat
++    nose
++=======
++>>>>>>> origin/master
      numpy
```
with
```
diff --cc pkgs/development/python-modules/django-redis/default.nix
index 63a3519eb745,4036e345a475..000000000000
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@@ -30,8 -30,8 +30,8 @@@ buildPythonPackage 
    src = fetchFromGitHub {
      owner = "jazzband";
      repo = "django-redis";
 -    rev = version;
 +    rev = "refs/tags/${version}";
-     hash = "sha256-eX9rUUvpkRrkZ82YalWn8s9DTw6nsbGzi1A6ibRoQGw=";
+     hash = "sha256-m7z3c7My24vrSSnyfDQ/LlWhy7pV4U0L8LATMvkfczc=";
    };
  
    postPatch = ''
diff --cc pkgs/development/python-modules/einops/default.nix
index 14e8b5ec9c6d,03c67d7ce527..000000000000
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@@ -3,12 -3,9 +3,11 @@@
  , chainer
  , fetchFromGitHub
  , hatchling
 +, jupyter
  , nbconvert
- , nbformat
  , numpy
  , parameterized
 +, pillow
  , pytestCheckHook
  , pythonOlder
  }:
@@@ -31,12 -28,9 +30,11 @@@ buildPythonPackage rec 
  
    nativeCheckInputs = [
      chainer
 +    jupyter
      nbconvert
-     nbformat
      numpy
      parameterized
 +    pillow
      pytestCheckHook
    ];
  
```
