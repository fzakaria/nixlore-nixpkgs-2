From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 15:55:45 +0000
Message-ID: <191357.c1274922712@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1274922712
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`goverlay` failing to build here:~~

Fails on master too with --rebuild, so not this PR's fault.

```
goverlay> SetupCompilerFilename: Searching compiler ...
goverlay> SearchCompilerCandidates Value=fpc File=/nix/store/m6v1wh57xw17i0qfxfjd9iiww6mk0hbb-fpc-3.2.2/bin/fpc
goverlay> Hint: (lazarus) [RunTool] "/nix/store/m6v1wh57xw17i0qfxfjd9iiww6mk0hbb-fpc-3.2.2/bin/fpc" "-iWTOTP"
goverlay> Hint: (lazarus) [RunTool] "/nix/store/m6v1wh57xw17i0qfxfjd9iiww6mk0hbb-fpc-3.2.2/bin/fpc" "-va" "compilertest.pas"
goverlay> SetupCompilerFilename: using /nix/store/m6v1wh57xw17i0qfxfjd9iiww6mk0hbb-fpc-3.2.2/bin/fpc
goverlay> Hint: (lazarus) storing Lazarus directory "/nix/store/cp32p80yrq0frqxdvc2ninxy1g49kihn-lazarus-qt5-2.2.2-0/share/lazarus/" Compiler path "/nix/store/m6v1wh57xw17i0qfxfjd9iiww6mk0hbb-fpc-3.2.2/bin/fpc" in "/build/tmp.yHDu5PByqF/.lazarus/environmentoptions.xml"
goverlay> Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /nix/store/cp32p80yrq0frqxdvc2ninxy1g49kihn-lazarus-qt5-2.2.2-0/share/lazarus/components/opengl/lib/x86_64-linux/qt5/LazOpenGLContext.compiled
goverlay> Error: (lazarus) unable to create package output directory "/nix/store/cp32p80yrq0frqxdvc2ninxy1g49kihn-lazarus-qt5-2.2.2-0/share/lazarus/components/opengl/lib/x86_64-linux/qt5" of package "LazOpenGLContext 0.0.1"
goverlay> Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: "/nix/store/cp32p80yrq0frqxdvc2ninxy1g49kihn-lazarus-qt5-2.2.2-0/share/lazarus/components/opengl/lib/x86_64-linux/qt5/"
goverlay> TParsedCompilerOptions.SetOutputDirectoryOverride New=/build/tmp.yHDu5PByqF/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt5
goverlay> Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/tmp.yHDu5PByqF/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt5/LazOpenGLContext.compiled
goverlay> An unhandled exception occurred at $00000000004449C6:
goverlay> EThread: Failed to create new thread
goverlay>   $00000000004449C6
goverlay>   $0000000000444DE1
goverlay>   $0000000000A79854
goverlay>   $0000000000A77998
goverlay>   $000000000052954A
goverlay>   $00000000005AD1BB
goverlay>   $0000000000405746
goverlay>   $0000000000405233
goverlay>   $000000000040349B
goverlay>   $0000000000408D23
goverlay>   $000000000040B939
```
