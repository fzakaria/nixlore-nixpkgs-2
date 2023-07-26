From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: 2.13.2 -> 2.14.0 (+ add qscintilla-qt6)
Date: Wed, 26 Jul 2023 11:25:14 +0000
Message-ID: <245408.r1547503812@nixpkgs.nixlore.dev>
In-Reply-To: <245408@nixpkgs.nixlore.dev>
References: <245408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245408#pullrequestreview-1547503812
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

code looks good but there are a few build failures when trying to build this;
```
(buildPhase): [ 75%] Berror: builder for '/nix/store/p4bbzj00rr51f8r5s3w16v2rzk8faczn-tora-3.2.176.drv' failed with exit code 2;
       last 10 log lines:
       >       |                        ~~~~~~~~~~~~~~~~~~~~~^~~~~~~
       > In file included from /nix/store/7m1px7m2zvidm7w3s93qjgvpkvdzwp8c-qtbase-5.15.9-dev/include/QtCore/QMap:1,
       >                  from /nix/store/z23h6nfzh2p4i0hdcxgvbn735whbq4zb-qscintilla-2.14.0/include/Qsci/qscilexer.h:26,
       >                  from /nix/store/z23h6nfzh2p4i0hdcxgvbn735whbq4zb-qscintilla-2.14.0/include/Qsci/qscilexersql.h:27,
       >                  from /build/source/src/core/tosyntaxanalyzer.h:40:
       > /nix/store/7m1px7m2zvidm7w3s93qjgvpkvdzwp8c-qtbase-5.15.9-dev/include/QtCore/qmap.h:1360:10: note: declared here
       >  1360 | QList<T> QMap<Key, T>::values(const Key &key) const
       >       |          ^~~~~~~~~~~~
       > make[1]: *** [CMakeFiles/Makefile2:238: src/CMakeFiles/tora.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/p4bbzj00rr51f8r5s3w16v2rzk8faczn-tora-3.2.176.drv'.

 (buildPhase): /nix/store/7m1px7m2zvidm7w3s93qjgvpkvdzwp8c-qtbase-5.15.9-dev/bin/moc -DOPENSCAD_VERSION=2021.01 -Derror: builder for '/nix/store/40gz11iixyxbh12yy8j9m6jn0wqn0sgh-sonic-pi-4.4.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 98%] Building CXX object gui/qt/CMakeFiles/sonic-pi.dir/sonic-pi_autogen/EWIEGA46WW/qrc_help_files.cpp.o
       > [ 99%] Building CXX object gui/qt/CMakeFiles/sonic-pi.dir/son
ic-pi_autogen/EWIEGA46WW/qrc_info_files.cpp.o
       > /build/source/app/gui/qt/widgets/sonicpiscintilla.cpp: In member function 'virtual void SonicPiSc
intilla::setText(const QString&)':
       > /build/source/app/gui/qt/widgets/sonicpiscintilla.cpp:685:30: error: 'ScintillaBytesConstData' was not declared in this scope
       >   685 |   SendScintilla(SCI_SETTEXT, ScintillaBytesConstData(textAsBytes(text)));
       >       |                              ^~~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [gui/qt/CMakeFiles/sonic-pi.dir/build.make:3760: gui/qt/CMakeFiles/sonic-pi.dir/widgets/sonicpiscintilla.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:350: gui/qt/CMakeFiles/sonic-pi.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
       For full logs, run 'nix log /nix/store/40gz11iixyxbh12yy8j9m6jn0wqn0sgh-sonic-pi-4.4.0.drv'.

(buildPhaserror: builder for '/nix/store/jg72glzclngyxdsmd3h8x3addi0n5ff5-tortoisehg-6.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > checking for references to /build/ in /nix/store/9qll15jjl9gpf6rrcr19awm183jfdhvi-tortoisehg-6.2.2-dist...
       > patching script interpreter paths in /nix/store/9qll15jjl9gpf6rrcr19awm183jfdhvi-tortoisehg-6.2.2-dist
       > Rewriting #!/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10 to #!/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12
       > wrapping `/nix/store/8a2fpchgl6j7vkrjhy12lh2bfvb12jqb-tortoisehg-6.2.2/bin/.thg-wrapped'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > rewriting symlink /nix/store/8a2fpchgl6j7vkrjhy12lh2bfvb12jqb-tortoisehg-6.2.2/bin/.tortoisehg-wrapped to be relative to /nix/store/8a2fpchgl6j7vkrjhy12lh2bfvb12jqb-tortoisehg-6.2.2
       > running install tests
       > test: thg smoke test
       > thg help output was not captured. Seems like package is broken.
       For full logs, run 'nix log /nix/store/jg72glzclngyxdsmd3h8x3addi0n5ff5-tortoisehg-6.2.2.drv'.
```
