From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Mon, 31 Jul 2023 15:39:09 +0000
Message-ID: <223554.rc1279499398@nixpkgs.nixlore.dev>
In-Reply-To: <223554.rc1215596811@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.rc1215596811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1279499398
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fast and beautiful note-taking app";
> +    homepage = "https://www.get-notes.com";
> +    downloadPage = "https://github.com/nuttyartist/notes";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;

notes, notes.passthru.tests on x86_64-darwin:
Unexpected error: command failed with exit code 1

       > [ 69%] Building CXX object CMakeFiles/Notes.dir/src/treeviewlogic.cpp.o
       > [ 70%] Building CXX object CMakeFiles/Notes.dir/src/framelesswindow.mm.o
       > /tmp/nix-build-notes-2.2.0.drv-0/source/src/framelesswindow.mm:4:12: fatal error: 'Cocoa/Cocoa.h' file not found
       > #  include <Cocoa/Cocoa.h>
       >            ^~~~~~~~~~~~~~~
       > 1 error generated.
       > make[2]: *** [CMakeFiles/Notes.dir/build.make:975: CMakeFiles/Notes.dir/src/framelesswindow.mm.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:98: CMakeFiles/Notes.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/gs1k9wrjw21z240v8ngic7jaz0hw445g-notes-2.2.0.drv'.
