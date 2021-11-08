From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shogun fails to build on master
Date: Mon, 08 Nov 2021 21:25:38 +0000
Message-ID: <142811.c963589315@nixpkgs.nixlore.dev>
In-Reply-To: <142811@nixpkgs.nixlore.dev>
References: <142811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142811#issuecomment-963589315
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was working on making it build on Darwin and adding it as a Python 3 module. Well, I did, but I didn't feel motivated to create a PR.

As you comment, upstream has been inactive for almost a year, the latest release is several years old, and it becomes harder and harder to make it work, and the patches would start to accumulate.

- To make it work on Darwin we need two upstream patches that fix the build with newer compiler versions.
- In the current derivation, the Python interface is not built because the CMake flag is not the right one. When enabled, Swig 3 is used to generate the Python interface, but Swig 3 doesn't support Python 3.8+ (and with Swig 4 just fails). It can be fixed with a patch, that feels more like a hack, intercepting the Makefile build, so I am not happy with it:
  
  ``` patch
  +  preBuild = lib.optionalString (pythonSupport && pythonPackages.pythonAtLeast "3.8") ''
  +    # Swig 3 doesn't work with Python 3.8 (https://github.com/swig/swig/pull/1587)
  +    # so we need to patch the generated 'shogunPYTHON_wrap.cxx' source before compiling it.
  +    make interface_python_src
  +    make -f src/interfaces/python/CMakeFiles/_interface_python.dir/build.make src/interfaces/python/shogunPYTHON_wrap.cxx
  +    echo "patching shogunPYTHON_wrap.cxx"
  +    sed -i 's/_PyObject_GC_UNTRACK/PyObject_GC_UnTrack/g' src/interfaces/python/shogunPYTHON_wrap.cxx
     '';
  ```
  Another small patch is needed to fix the deprecated `time.clock()`.

  Also, I wasn't happy that adding it as a Python module will recompile the entire library again, which takes too much time IMO.

- I haven't checked if it is possible to build with Eigen 3.4 because it takes forever to compile. It could probably work on the development version. Note that the development version doesn't support Eigen 3.4 because of this, but it may work:

  ``` cmake
    IF(${EIGEN3_VERSION_STRING} VERSION_GREATER 3.3.9)
      MESSAGE(FATAL_ERROR "The system Eigen3 version ${EIGEN3_VERSION_STRING} isn't supported!")
    ENDIF()
  ```

  But there is no such limitation on the 6.1.4 release, which probably means it would require another patch to fix the code, if somebody figures out.

So, I'd argue that the package is too old now, and the derivation has too many issues, and it's too much of a hassle to maintain it, so it's probably better to just remove it.
