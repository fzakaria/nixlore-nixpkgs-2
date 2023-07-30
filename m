From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Sun, 30 Jul 2023 16:38:00 +0000
Message-ID: <245433.c1657215935@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657215935
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted Mesa locally to a version that works on Darwin and OpenMW refuses to build, citing a missing plugin. Specifically `OSGPlugins_osgdb_png_LIBRARY=<not found>`. This might possibly be due to not using the OpenMW-specific OSG.
```
CMake Error at cmake/LibFindMacros.cmake:356 (message):
  REQUIRED PACKAGE NOT FOUND

  We only found some files of OSGPlugins, not all of them.  Perhaps your
  installation is incomplete or maybe we just didn't look in the right place?
  This package is REQUIRED and you need to install it or adjust CMake
  configuration in order to continue building OpenMW.

  Relevant CMake configuration variables:

    OSGPlugins_osgdb_bmp_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_bmp.so
    OSGPlugins_osgdb_dds_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_dds.so
    OSGPlugins_osgdb_freetype_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_freetype.so
    OSGPlugins_osgdb_jpeg_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_jpeg.so
    OSGPlugins_osgdb_osg_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_osg.so
    OSGPlugins_osgdb_png_LIBRARY=<not found>
    OSGPlugins_osgdb_serializers_osg_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_serializers_osg.so
    OSGPlugins_osgdb_tga_LIBRARY=/nix/store/d49fnwz27hf48xfp71x700jhafpdlgcb-openscenegraph-3.6.5/lib/osgPlugins-3.6.5/osgdb_tga.so

  You may use CMake GUI, cmake -D or ccmake to modify the values.  Delete
  CMakeCache.txt to discard all values and force full re-detection if
  necessary.
```
