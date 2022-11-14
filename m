From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Mon, 14 Nov 2022 02:22:58 +0000
Message-ID: <201027.c1312953002@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1312953002
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've redesigned the flutter package architecture. This will hopefully allow `mkFlutterApp` to be reimplemented, sharing much of the existing flutter package logic.

It would do something like this:

1. Use a wrapped, FHS Flutter package to run `flutter build linux`
2. Patch `libflutter_linux_gtk.so` to correct the RUNPATH due to its dependency on libepoxy

This new Flutter package now does the rest of the work in terms of providing CMake dependencies and library locations.

I'm curious to hear your thoughts on this @mkg20001.
