From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oraclejdk8: 8u271 -> 8u281
Date: Mon, 25 Jan 2021 18:46:10 +0000
Message-ID: <110798.c767031519@nixpkgs.nixlore.dev>
In-Reply-To: <110798@nixpkgs.nixlore.dev>
References: <110798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110798#issuecomment-767031519
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

processing breaks w/ the updated jdk.
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5jggjh0cb1q4yzycxqzpk0r8b3nyfijb-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Buildfile: /build/source/build/build.xml

build:

ignore-tools:
     [echo] Ignore the 'Unable to locate tools.jar' message.
     [echo] The tools.jar file is not required to build Processing.

check-linux-arm32:

check-linux-arm64:

revision-check:

linux-check-os:

subprojects-build:

methods-check:

methods-build:

compile:
    [mkdir] Created dir: /build/source/core/methods/bin
    [javac] Compiling 1 source file to /build/source/core/methods/bin

dist:
      [jar] Building jar: /build/source/core/methods/methods.jar

compile:
  [methods] No changes to PApplet API.
    [mkdir] Created dir: /build/source/core/bin
    [javac] Compiling 56 source files to /build/source/core/bin
    [javac] ----------
    [javac] 1. ERROR in /build/source/core/src/processing/javafx/PSurfaceFX.java (at line 249)
    [javac] 	float renderScale = Screen.getMainScreen().getRenderScale();
    [javac] 	                                           ^^^^^^^^^^^^^^
    [javac] The method getRenderScale() is undefined for the type Screen
    [javac] ----------
    [javac] 2. ERROR in /build/source/core/src/processing/javafx/PSurfaceFX.java (at line 252)
    [javac] 	renderScale = Math.max(renderScale, s.getRenderScale());
    [javac] 	                                      ^^^^^^^^^^^^^^
    [javac] The method getRenderScale() is undefined for the type Screen
    [javac] ----------
    [javac] 3. ERROR in /build/source/core/src/processing/javafx/PSurfaceFX.java (at line 255)
    [javac] 	float uiScale = Screen.getMainScreen().getUIScale();
    [javac] 	                                       ^^^^^^^^^^
    [javac] The method getUIScale() is undefined for the type Screen
    [javac] ----------
    [javac] 3 problems (3 errors)

BUILD FAILED
/build/source/build/build.xml:290: The following error occurred while executing this line:
/build/source/build/build.xml:346: The following error occurred while executing this line:
/build/source/core/build.xml:57: Compile failed; see the compiler error output for details.
