From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: support x86_64-darwin platform
Date: Fri, 27 Nov 2020 02:41:48 +0000
Message-ID: <105109.c734574947@nixpkgs.nixlore.dev>
In-Reply-To: <105109@nixpkgs.nixlore.dev>
References: <105109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105109#issuecomment-734574947
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also some drive-by tests of the other versions:

```
$ nix run '((import ./. {}).dart.override { version = "1.24.3"; })' -c dart /tmp/helloworld.dart  
[2 built, 0.0 MiB DL]
Hello, world
$ nix run '((import ./. {}).dart.override { version = "1.24.3"; })' -c dart --version
Dart VM version: 1.24.3 (Wed Dec 13 23:26:59 2017) on "macos_x64"

$ nix run '((import ./. {}).dart.override { version = "2.10.0"; })' -c dart /tmp/helloworld.dart  
[2 built, 0.0 MiB DL]
Hello, world
$ nix run '((import ./. {}).dart.override { version = "2.10.0"; })' -c dart --version
Dart SDK version: 2.10.0 (stable) (Mon Sep 28 09:21:23 2020 +0200) on "macos_x64"

$ nix run '((import ./. {}).dart.override { version = "2.9.0-4.0.dev"; })' -c dart /tmp/helloworld.dart  
[2 built, 0.0 MiB DL]
Hello, world
$ nix run '((import ./. {}).dart.override { version = "2.9.0-4.0.dev"; })' -c dart --version
Dart VM version: 2.9.0-4.0.dev (dev) (Tue Apr 28 09:41:22 2020 +0200) on "macos_x64"

$ nix run '((import ./. {}).dart.override { version = "2.11.0-161.0.dev"; })' -c dart /tmp/helloworld.dart  
[2 built, 0.0 MiB DL]
Hello, world
$ nix run '((import ./. {}).dart.override { version = "2.11.0-161.0.dev"; })' -c dart --version
Dart SDK version: 2.11.0-161.0.dev (dev) (Thu Sep 24 17:00:45 2020 -0700) on "macos_x64"
```
