From: "champignoom" <champignoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxFormBuilder fails to build, ld: framework not found Cocoa
Date: Tue, 06 Dec 2022 10:33:29 +0000
Message-ID: <204760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204760
X-GitHub-Login: champignoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LnL7/nix-darwin/issues/574

### Steps To Reproduce
Steps to reproduce the behavior:
1. add wxformbuilder to darwin-configuration.nix and then rebuild

### Build log
```
# xcode command line tool is installed

$ xcode-select --version
xcode-select version 2396.
```
```
#  ~/.nixpkgs/darwin-configuration.nix

{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs;
    [
     # ...
      wxformbuilder
    ];
  services.nix-daemon.enable = true;
  system.stateVersion = 4;
}
```
```
$ darwin-rebuild switch
building the system configuration...
these 4 derivations will be built:
  /nix/store/9gnvsixr2hk1lcmcd08bagj37q85ngn8-wxFormBuilder-unstable-2020-08-18.drv
  /nix/store/7rk5ca99r4g663ivliar553bhpw34cla-system-path.drv
  /nix/store/vb5lcf9jng1g5kjmxiz1fcf0jn65hy2c-system-applications.drv
  /nix/store/hzlb8dpfpjh0nl7bsspkygyzmz5p5nm1-darwin-system-22.11pre408898.2277e4c9010+darwin4.0000000.drv
these 5 paths will be fetched (11.65 MiB download, 61.40 MiB unpacked):
  /nix/store/axzgbg63xs87wy0s3ykllzg1fsylbgdz-meson-0.63.1
  /nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5
  /nix/store/qmpzzhpqw7f9j5qabkw7p3kivxb3773j-apple-framework-AGL
  /nix/store/qsc5xhmzix65a9561czkh9wmrxpqm5bd-source
  /nix/store/sb1k062s98nrzmpaylf0znld69hfj666-ninja-1.11.0
copying path '/nix/store/qsc5xhmzix65a9561czkh9wmrxpqm5bd-source' from 'https://cache.nixos.org'...
copying path '/nix/store/axzgbg63xs87wy0s3ykllzg1fsylbgdz-meson-0.63.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qmpzzhpqw7f9j5qabkw7p3kivxb3773j-apple-framework-AGL' from 'https://cache.nixos.org'...
copying path '/nix/store/sb1k062s98nrzmpaylf0znld69hfj666-ninja-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5' from 'https://cache.nixos.org'...
building '/nix/store/9gnvsixr2hk1lcmcd08bagj37q85ngn8-wxFormBuilder-unstable-2020-08-18.drv'...
unpacking sources
unpacking source archive /nix/store/qsc5xhmzix65a9561czkh9wmrxpqm5bd-source
source root is source
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/lib --libexecdir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/libexec         --bindir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/bin --sbindir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/sbin         --includedir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/include         --mandir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/man --infodir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/info         --localedir=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18
The Meson build system
Version: 0.63.1
Source dir: /private/tmp/nix-build-wxFormBuilder-unstable-2020-08-18.drv-0/source
Build dir: /private/tmp/nix-build-wxFormBuilder-unstable-2020-08-18.drv-0/source/build
Build type: native build
Project name: wxformbuilder
Project version: undefined
C++ compiler for the host machine: clang++ (clang 11.1.0 "clang version 11.1.0")
C++ linker for the host machine: clang++ ld64 530
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C++ supports arguments -Wall: YES
Compiler for C++ supports arguments -Wextra: YES
Compiler for C++ supports arguments -Winit-self: YES
Compiler for C++ supports arguments -Wimplicit-fallthrough: YES
Compiler for C++ supports arguments -Wpedantic: YES
Compiler for C++ supports arguments -Wdelete-non-virtual-dtor: YES
Compiler for C++ supports arguments -Wlogical-op: NO
Compiler for C++ supports arguments -Wduplicated-cond: NO
Compiler for C++ supports arguments -Wduplicated-branches: NO
Compiler for C++ supports arguments -Wno-overloaded-virtual: YES
Compiler for C++ supports arguments -Wtautological-compare: YES
Compiler for C++ supports arguments -Wextra-semi: YES
Compiler for C++ supports arguments -Wno-inconsistent-missing-override: YES
Compiler for C++ supports arguments -Wno-ignored-qualifiers: YES
Compiler for C++ supports arguments -Wno-unused-parameter: YES
Compiler for C++ supports arguments -Wno-cast-function-type: NO
meson.build:21: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
meson.build:21: WARNING: Consider using the built-in warning_level option instead of using "-Wextra".
wx-config found: YES (/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/bin/wx-config) 3.1.5
Run-time dependency WxWidgets found: YES 3.1.5
wx-config found: YES (/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/bin/wx-config) 3.1.5
Run-time dependency WxWidgets found: YES 3.1.5

Executing subproject ticpp

ticpp| Project name: ticpp
ticpp| Project version: undefined
ticpp| C++ compiler for the host machine: clang++ (clang 11.1.0 "clang version 11.1.0")
ticpp| C++ linker for the host machine: clang++ ld64 530
ticpp| Build targets in project: 1
ticpp| Subproject ticpp finished.

Build targets in project: 8

wxformbuilder undefined

  Subprojects
    ticpp        : YES

  User defined options
    auto_features: enabled
    bindir       : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/bin
    buildtype    : plain
    includedir   : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/include
    infodir      : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/info
    libdir       : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/lib
    libexecdir   : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/libexec
    localedir    : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/locale
    mandir       : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/share/man
    prefix       : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18
    sbindir      : /nix/store/m94nvf1z3cljb7yxn33v8qjd4bxja631-wxFormBuilder-unstable-2020-08-18/sbin
    wrap_mode    : nodownload

Found ninja-1.11.0 at /nix/store/sb1k062s98nrzmpaylf0znld69hfj666-ninja-1.11.0/bin/ninja
meson: enabled parallel building
building
build flags: -j16 -l16
[1/66] Compiling C++ object subprojects/ticpp/libticpp.a.p/tinystr.cpp.o
[2/66] Compiling C++ object subprojects/ticpp/libticpp.a.p/tinyxmlerror.cpp.o
[3/66] Compiling C++ object subprojects/ticpp/libticpp.a.p/tinyxmlparser.cpp.o
[4/66] Compiling C++ object subprojects/ticpp/libticpp.a.p/tinyxml.cpp.o
[5/66] Compiling C++ object wxformbuilder.p/src_md5_md5.cc.o
[6/66] Compiling C++ object subprojects/ticpp/libticpp.a.p/ticpp.cpp.o
[7/66] Linking static target subprojects/ticpp/libticpp.a
[8/66] Compiling C++ object libplugin_interface.a.p/sdk_plugin_interface_forms_wizard.cpp.o
[9/66] Compiling C++ object wxformbuilder.p/src_codegen_codeparser.cpp.o
[10/66] Compiling C++ object wxformbuilder.p/src_codegen_codewriter.cpp.o
[11/66] Compiling C++ object libplugin_interface.a.p/sdk_plugin_interface_xrcconv.cpp.o
[12/66] Linking static target libplugin_interface.a
[13/66] Compiling C++ object wxformbuilder.p/src_codegen_xrccg.cpp.o
[14/66] Compiling C++ object wxformbuilder.p/src_codegen_codegen.cpp.o
[15/66] Compiling C++ object wxformbuilder.p/src_maingui.cpp.o
[16/66] Compiling C++ object wxformbuilder.p/src_model_types.cpp.o
[17/66] Compiling C++ object wxformbuilder.p/src_rad_cmdproc.cpp.o
[18/66] Compiling C++ object wxformbuilder.p/src_codegen_phpcg.cpp.o
[19/66] Compiling C++ object wxformbuilder.p/src_codegen_pythoncg.cpp.o
[20/66] Compiling C++ object wxformbuilder.p/src_codegen_luacg.cpp.o
[21/66] Compiling C++ object wxformbuilder.p/src_codegen_cppcg.cpp.o
[22/66] Compiling C++ object wxformbuilder.p/src_model_xrcfilter.cpp.o
[23/66] Compiling C++ object wxformbuilder.p/src_rad_about.cpp.o
[24/66] Compiling C++ object wxformbuilder.p/src_model_objectbase.cpp.o
[25/66] Compiling C++ object wxformbuilder.p/src_rad_bitmaps.cpp.o
[26/66] Compiling C++ object wxformbuilder.p/src_rad_codeeditor_codeeditor.cpp.o
[27/66] Compiling C++ object wxformbuilder.p/src_model_database.cpp.o
[28/66] Compiling C++ object wxformbuilder.p/src_rad_geninheritclass_geninhertclass_gui.cpp.o
[29/66] Compiling C++ object wxformbuilder.p/src_rad_designer_innerframe.cpp.o
[30/66] Compiling C++ object wxformbuilder.p/src_rad_designer_menubar.cpp.o
[31/66] Compiling C++ object wxformbuilder.p/src_rad_dataobject_dataobject.cpp.o
[32/66] Compiling C++ object wxformbuilder.p/src_rad_appdata.cpp.o
[33/66] Compiling C++ object wxformbuilder.p/src_rad_designer_visualobj.cpp.o
[34/66] Compiling C++ object wxformbuilder.p/src_rad_geninheritclass_geninhertclass.cpp.o
[35/66] Compiling C++ object wxformbuilder.p/src_rad_cpppanel_cpppanel.cpp.o
[36/66] Compiling C++ object wxformbuilder.p/src_rad_designer_visualeditor.cpp.o
[37/66] Compiling C++ object wxformbuilder.p/src_rad_inspector_wxfbadvprops.cpp.o
../src/rad/inspector/wxfbadvprops.cpp:40:1: warning: extra ';' outside of a function is incompatible with C++98 [-Wc++98-compat-extra-semi]
wxPG_IMPLEMENT_PROPERTY_CLASS(wxFBSizeProperty, wxPGProperty, TextCtrl)
^
/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/include/wx-3.1/wx/propgrid/props.h:36:41: note: expanded from macro 'wxPG_IMPLEMENT_PROPERTY_CLASS'
wxIMPLEMENT_DYNAMIC_CLASS(NAME, UPCLASS); \
                                        ^
../src/rad/inspector/wxfbadvprops.cpp:91:1: warning: extra ';' outside of a function is incompatible with C++98 [-Wc++98-compat-extra-semi]
wxPG_IMPLEMENT_PROPERTY_CLASS(wxFBPointProperty, wxPGProperty, TextCtrl)
^
/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/include/wx-3.1/wx/propgrid/props.h:36:41: note: expanded from macro 'wxPG_IMPLEMENT_PROPERTY_CLASS'
wxIMPLEMENT_DYNAMIC_CLASS(NAME, UPCLASS); \
                                        ^
../src/rad/inspector/wxfbadvprops.cpp:148:1: warning: extra ';' outside of a function is incompatible with C++98 [-Wc++98-compat-extra-semi]
wxPG_IMPLEMENT_PROPERTY_CLASS(wxFBBitmapProperty, wxPGProperty, TextCtrl)
^
/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/include/wx-3.1/wx/propgrid/props.h:36:41: note: expanded from macro 'wxPG_IMPLEMENT_PROPERTY_CLASS'
wxIMPLEMENT_DYNAMIC_CLASS(NAME, UPCLASS); \
                                        ^
../src/rad/inspector/wxfbadvprops.cpp:970:1: warning: extra ';' outside of a function is incompatible with C++98 [-Wc++98-compat-extra-semi]
wxPG_IMPLEMENT_PROPERTY_CLASS(wxFBFontProperty, wxPGProperty, TextCtrlAndButton)
^
/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/include/wx-3.1/wx/propgrid/props.h:36:41: note: expanded from macro 'wxPG_IMPLEMENT_PROPERTY_CLASS'
wxIMPLEMENT_DYNAMIC_CLASS(NAME, UPCLASS); \
                                        ^
4 warnings generated.
[38/66] Compiling C++ object wxformbuilder.p/src_rad_luapanel_luapanel.cpp.o
[39/66] Compiling C++ object wxformbuilder.p/src_rad_inspector_objinspect.cpp.o
[40/66] Compiling C++ object wxformbuilder.p/src_rad_wxfbevent.cpp.o
[41/66] Compiling C++ object wxformbuilder.p/src_rad_menueditor.cpp.o
[42/66] Compiling C++ object wxformbuilder.p/src_rad_objecttree_objecttree.cpp.o
[43/66] Compiling C++ object wxformbuilder.p/src_rad_title.cpp.o
[44/66] Compiling C++ object wxformbuilder.p/src_rad_palette.cpp.o
[45/66] Compiling C++ object wxformbuilder.p/src_rad_mainframe.cpp.o
[46/66] Compiling C++ object wxformbuilder.p/src_utils_annoyingdialog.cpp.o
[47/66] Compiling C++ object wxformbuilder.p/src_rad_phppanel_phppanel.cpp.o
[48/66] Compiling C++ object wxformbuilder.p/src_rad_pythonpanel_pythonpanel.cpp.o
[49/66] Compiling C++ object wxformbuilder.p/src_rad_wxfbmanager.cpp.o
[50/66] Compiling C++ object wxformbuilder.p/src_rad_xrcpreview_xrcpreview.cpp.o
[51/66] Compiling C++ object wxformbuilder.p/src_rad_xrcpanel_xrcpanel.cpp.o
[52/66] Compiling C++ object wxformbuilder.p/src_utils_stringutils.cpp.o
[53/66] Compiling C++ object wxformbuilder.p/src_utils_filetocarray.cpp.o
[54/66] Compiling C++ object wxformbuilder.p/src_utils_wxfbipc.cpp.o
[55/66] Compiling C++ object wxformbuilder.p/src_utils_typeconv.cpp.o
[56/66] Linking target wxformbuilder
FAILED: wxformbuilder
clang++  -o wxformbuilder wxformbuilder.p/src_codegen_codegen.cpp.o wxformbuilder.p/src_codegen_codeparser.cpp.o wxformbuilder.p/src_codegen_codewriter.cpp.o wxformbuilder.p/src_codegen_cppcg.cpp.o wxformbuilder.p/src_codegen_luacg.cpp.o wxformbuilder.p/src_codegen_phpcg.cpp.o wxformbuilder.p/src_codegen_pythoncg.cpp.o wxformbuilder.p/src_codegen_xrccg.cpp.o wxformbuilder.p/src_maingui.cpp.o wxformbuilder.p/src_md5_md5.cc.o wxformbuilder.p/src_model_database.cpp.o wxformbuilder.p/src_model_objectbase.cpp.o wxformbuilder.p/src_model_types.cpp.o wxformbuilder.p/src_model_xrcfilter.cpp.o wxformbuilder.p/src_rad_about.cpp.o wxformbuilder.p/src_rad_appdata.cpp.o wxformbuilder.p/src_rad_bitmaps.cpp.o wxformbuilder.p/src_rad_cmdproc.cpp.o wxformbuilder.p/src_rad_codeeditor_codeeditor.cpp.o wxformbuilder.p/src_rad_cpppanel_cpppanel.cpp.o wxformbuilder.p/src_rad_dataobject_dataobject.cpp.o wxformbuilder.p/src_rad_designer_innerframe.cpp.o wxformbuilder.p/src_rad_designer_menubar.cpp.o wxformbuilder.p/src_rad_designer_visualeditor.cpp.o wxformbuilder.p/src_rad_designer_visualobj.cpp.o wxformbuilder.p/src_rad_geninheritclass_geninhertclass_gui.cpp.o wxformbuilder.p/src_rad_geninheritclass_geninhertclass.cpp.o wxformbuilder.p/src_rad_inspector_objinspect.cpp.o wxformbuilder.p/src_rad_inspector_wxfbadvprops.cpp.o wxformbuilder.p/src_rad_luapanel_luapanel.cpp.o wxformbuilder.p/src_rad_mainframe.cpp.o wxformbuilder.p/src_rad_menueditor.cpp.o wxformbuilder.p/src_rad_objecttree_objecttree.cpp.o wxformbuilder.p/src_rad_palette.cpp.o wxformbuilder.p/src_rad_phppanel_phppanel.cpp.o wxformbuilder.p/src_rad_pythonpanel_pythonpanel.cpp.o wxformbuilder.p/src_rad_title.cpp.o wxformbuilder.p/src_rad_wxfbevent.cpp.o wxformbuilder.p/src_rad_wxfbmanager.cpp.o wxformbuilder.p/src_rad_xrcpanel_xrcpanel.cpp.o wxformbuilder.p/src_rad_xrcpreview_xrcpreview.cpp.o wxformbuilder.p/src_utils_annoyingdialog.cpp.o wxformbuilder.p/src_utils_filetocarray.cpp.o wxformbuilder.p/src_utils_stringutils.cpp.o wxformbuilder.p/src_utils_typeconv.cpp.o wxformbuilder.p/src_utils_wxfbipc.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -Wl,-undefined,error libplugin_interface.a subprojects/ticpp/libticpp.a -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_stc-3.1 -lwx_osx_cocoau_propgrid-3.1 -lwx_osx_cocoau_aui-3.1 -lwx_osx_cocoau_ribbon-3.1 -lwx_osx_cocoau_richtext-3.1 -lwx_osx_cocoau_xrc-3.1 -lwx_osx_cocoau_html-3.1 -lwx_osx_cocoau_qa-3.1 -lwx_osx_cocoau_core-3.1 -lwx_baseu_xml-3.1 -lwx_baseu_net-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_media-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_stc-3.1 -lwx_osx_cocoau_propgrid-3.1 -lwx_osx_cocoau_aui-3.1 -lwx_osx_cocoau_ribbon-3.1 -lwx_osx_cocoau_richtext-3.1 -lwx_osx_cocoau_xrc-3.1 -lwx_osx_cocoau_html-3.1 -lwx_osx_cocoau_qa-3.1 -lwx_osx_cocoau_core-3.1 -lwx_baseu_xml-3.1 -lwx_baseu_net-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_media-3.1 -lwx_baseu-3.1
ld: framework not found Cocoa
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
[57/66] Compiling C++ object libforms.dylib.p/plugins_forms_forms.cpp.o
[58/66] Compiling C++ object libcontainers.dylib.p/plugins_containers_containers.cpp.o
[59/66] Compiling C++ object liblayout.dylib.p/plugins_layout_layout.cpp.o
[60/66] Compiling C++ object libcommon.dylib.p/plugins_common_common.cpp.o
[61/66] Compiling C++ object libadditional.dylib.p/plugins_additional_additional.cpp.o
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/9gnvsixr2hk1lcmcd08bagj37q85ngn8-wxFormBuilder-unstable-2020-08-18.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED: wxformbuilder
       > clang++  -o wxformbuilder wxformbuilder.p/src_codegen_codegen.cpp.o wxformbuilder.p/src_codegen_codeparser.cpp.o wxformbuilder.p/src_codegen_codewriter.cpp.o wxformbuilder.p/src_codegen_cppcg.cpp.o wxformbuilder.p/src_codegen_luacg.cpp.o wxformbuilder.p/src_codegen_phpcg.cpp.o wxformbuilder.p/src_codegen_pytho
ncg.cpp.o wxformbuilder.p/src_codegen_xrccg.cpp.o wxformbuilder.p/src_maingui.cpp.o wxformbuilder.p/src_md5_md5.cc.o wxformbuilder.p/src_model_database.cpp.o wxformbuilder.p/src_model_objectbase.cpp.o wxformbuilder.p/src_model_types.cpp.o wxformbuilder.p/src_model_xrcfilter.cpp.o wxformbuilder.p/src_rad_about.cpp.o wxformbuilder.p/src_rad_appdata.cpp.o wxformbuilder.p/src_rad_bitmaps.cpp.o wxformbuilder.p/src_rad_cmdproc.cpp.o wxformbuilder.p/src_rad_codeeditor_codeeditor.cpp
.o wxformbuilder.p/src_rad_cpppanel_cpppanel.cpp.o wxformbuilder.p/src_rad_dataobject_dataobject.cpp.o wxformbuilder.p/src_rad_designer_innerframe.cpp.o wxformbuilder.p/src_rad_designer_menubar.cpp.o wxformbuilder.p/src_rad_designer_visualeditor.cpp.o wxformbuilder.p/src_rad_designer_visualobj.cpp.o wxformbuilder.p/src_rad_geninheritclass_geninhertclass_gui.cpp.o wxformbuilder.p/src_rad_geninheritclass_geninhertclass.cpp.o wxformbuilder.p/src_rad_inspector_objinspect.cpp.o wxformbuilder.p/src_rad_inspector_wxfbadvprops.cpp.o wxformbuilder.p/src_rad_luapanel_luapanel.cpp.o wxformbuilder.p/src_rad_mainframe.cpp.o wxformbuilder.p/src_rad_menueditor.cpp.o wxformbuilder.p/src_rad_objecttree_objecttree.cpp.o wxformbuilder.p/src_rad_palette.cpp.o wxformbuilder.p/src_rad_phppanel_phppanel.cpp.o wx
{ config, lib, pkgs, ... }:
formbuilder.p/src_rad_pythonpanel_pythonpanel.cpp.o wxformbuilder.p/src_rad_title.cpp.o wxformbuilder.p/src_rad_wxfbevent.cpp.o wxformbuilder.p/src_rad_wxfbmanager.cpp.o wxformbuilder.p/src_rad_xrcpanel_xrcpanel.cpp.o wxformbuilder.p/src_rad_xrcpreview_xrcpreview.cpp.o wxformbuilder.p/src_utils_annoyingdialog.cpp.o wxformbuilder.p/src_utils_filetocarray.cpp.o wxformbuilder.p/src_utils_stringutils.cpp.o wxformbuilder.p/src_utils_typeconv.cpp.o wxformbuilder.p/src_utils_wxfbipc.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -Wl,-undefined,error libplugin_interface.a subprojects/ticpp/libticpp.a -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_stc-3.1 -lwx_osx_cocoau_propgrid-3.1 -lwx_osx_cocoau_aui-3.1 -lwx_osx_cocoau_ribbon-3.1 -lwx_osx_cocoau_richtext-3.1 -lwx_osx_cocoau_xrc-3.1 -lwx_osx_cocoau_html-3.1 -lwx_osx_cocoau_qa-3.1 -lwx_osx_cocoau_core-3.1 -lwx_baseu_xml-3.1 -lwx_baseu_net-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_media-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_stc-3.1 -lwx_osx_cocoau_propgrid-3.1 -lwx_osx_cocoau_aui-3.1 -lwx_osx_cocoau_ribbon-3.1 -lwx_osx_cocoau_richtext-3.1 -lwx_osx_cocoau_xrc-3.1 -lwx_osx_cocoau_html-3.1 -lwx_osx_cocoau_qa-3.1 -lwx_osx_cocoau_core-3.1 -lwx_baseu_xml-3.1 -lwx_baseu_net-3.1 -lwx_baseu-3.1 -framework IOKit -framework Carbon -framework Cocoa -framework QuartzCore -framework AudioToolbox -framework OpenGL -L/nix/store/fsb8094g01f84dz2a3mdkbrkw1qvh682-wxwidgets-3.1.5/lib -lSystem -lwx_osx_cocoau_media-3.1 -lwx_baseu-3.1
       > ld: framework not found Cocoa
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > [57/66] Compiling C++ object libforms.dylib.p/plugins_forms_forms.cpp.o
       > [58/66] Compiling C++ object libcontainers.dylib.p/plugins_containers_containers.cpp.o
       > [59/66] Compiling C++ object liblayout.dylib.p/plugins_layout_layout.cpp.o
       > [60/66] Compiling C++ object libcommon.dylib.p/plugins_common_common.cpp.o
       > [61/66] Compiling C++ object libadditional.dylib.p/plugins_additional_additional.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/9gnvsixr2hk1lcmcd08bagj37q85ngn8-wxFormBuilder-unstable-2020-08-18.drv'.
error: 1 dependencies of derivation '/nix/store/vb5lcf9jng1g5kjmxiz1fcf0jn65hy2c-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hzlb8dpfpjh0nl7bsspkygyzmz5p5nm1-darwin-system-22.11pre408898.2277e4c9010+darwin4.0000000.drv' failed to build
```
### Additional context
None.

### Notify maintainers

@matthuszagh @wegank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
(and then it hangs forever ...)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204760
