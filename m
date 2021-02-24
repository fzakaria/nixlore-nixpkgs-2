From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: set JAVA_HOME in wrapper to bundled version
Date: Wed, 24 Feb 2021 01:38:23 +0000
Message-ID: <112667.c784669226@nixpkgs.nixlore.dev>
In-Reply-To: <112667@nixpkgs.nixlore.dev>
References: <112667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112667#issuecomment-784669226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an unfortunate change, because I want to build using OpenJDK 11 and I am no longer able to without setting the JDK path to the path to `jdk11` in the Nix store. Before it would default to JAVA_HOME which was exactly what I wanted.

I understand the issue, but I am unsure of a solution that solves both scenarios.

1. The user only installs android-studio and wants to run java in the built-in terminal.
2. The user installs android-studio, and the JDK, and sets JAVA_HOME.

Looking at the .studio.sh-wrapped file, it looks like the JDK is detected through a few ways, with priority in order of
1. $STUDIO_JDK
1. ${XDG_CONFIG_HOME:-$HOME/.config}/Google/AndroidStudio4.1/studio.jdk
1. (If linux) $IDE_HOME/jre{64,}
1. $JDK_HOME
1. $JAVA_HOME
1. java in path

The IDE is then run with whatever JDK it found doing this, and presumably the project default is also then set using that logic.

It is not a solution in general, but would settings JDK_HOME in your environment fit your needs? If I remember correctly, android studio runs fine with openjdk 11 and 12.
