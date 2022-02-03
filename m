From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Thu, 03 Feb 2022 14:56:34 +0000
Message-ID: <154158.c1029073399@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#issuecomment-1029073399
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost...
Now the error is
```
; nix build --keep-failed .#jamesdsp
def-matcher: command not found
warning: unknown experimental feature 'ca-references'
warning: Git tree '/home/me/src/nixpkgs' is dirty
note: keeping build directory '/tmp/nix-build-jamesdsp-2.3.drv-0'
error: builder for '/nix/store/acr5a8s0yck7mzhbx4ysrw4larqghglp-jamesdsp-2.3.drv' failed with exit code 2;
       last 10 log lines:
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing
       > install flags: SHELL=/nix/store/pbfraw351mksnkp2ni9c4rkc9cpp89iv-bash-5.1-p12/bin/bash gsettingsschemadir=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3/share/gsettings-schemas/jamesdsp-2.3/glib-2.0/schemas/ gsettingsschemadir=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3/share/gsettings-schemas/jamesdsp-2.3/glib-2.0/schemas/ install
       > cd libjamesdsp/ && ( test -e Makefile || /nix/store/9rxahhjjksmy3gb4hwpapc7hxad233c6-qtbase-5.15.3-dev/bin/qmake -o Makefile /build/source/libjamesdsp/libjamesdsp.pro PREFIX=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3 NIX_OUTPUT_OUT=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3 NIX_OUTPUT_DEV=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3 NIX_OUTPUT_BIN=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3 NIX_OUTPUT_DOC=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3/share/doc/qt-5.15.3 NIX_OUTPUT_QML=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3/lib/qt-5.15.3/qml NIX_OUTPUT_PLUGIN=/nix/store/9q611syxdv653n4ia1nay1xmwxm81q4c-jamesdsp-2.3/lib/qt-5.15.3/plugins CONFIG+=release ) && make -f Makefile install
       > make[1]: Entering directory '/build/source/libjamesdsp'
       > mkdir: cannot create directory '/usr': Permission denied
       > make[1]: *** [Makefile:1039: install_target] Error 1
       > make[1]: Leaving directory '/build/source/libjamesdsp'
       > make: *** [Makefile:60: sub-libjamesdsp-install_subtargets] Error 2
       For full logs, run 'nix log /nix/store/acr5a8s0yck7mzhbx4ysrw4larqghglp-jamesdsp-2.3.drv'.
```
And in fact if I check `source/libjamesdsp/Makefile` in the build dir I find at the end:
```
1036   │ ####### Install
1037   │ 
1038   │ install_target: first FORCE
1039   │     @test -d $(INSTALL_ROOT)/usr/lib || mkdir -p $(INSTALL_ROOT)/usr/lib
1040   │     $(QINSTALL) $(TARGET) $(INSTALL_ROOT)/usr/lib/$(TARGET)
1041   │ 
1042   │ uninstall_target: FORCE
1043   │     -$(DEL_FILE) $(INSTALL_ROOT)/usr/lib/$(TARGET)
1044   │     -$(DEL_DIR) $(INSTALL_ROOT)/usr/lib/ 
1045   │ 
1046   │ 
1047   │ install: install_target  FORCE
1048   │ 
1049   │ uninstall: uninstall_target  FORCE
1050   │ 
1051   │ FORCE:
1052   │ 
```
Maybe someone at @NixOS/qt-kde who is familiar with `qmake` can help me fix this
