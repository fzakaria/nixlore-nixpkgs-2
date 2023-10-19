From: "DanTup" <DanTup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Thu, 19 Oct 2023 09:55:38 +0000
Message-ID: <260278.c1770470858@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1770470858
X-GitHub-Login: DanTup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋

I work on the Dart VS Code extension and think the reason for @darichey's issue could be that the file `bin/snapshots/analysis_server.dart.snapshot` is missing from the Dart SDK.

In the change linked above was this code:

https://github.com/NixOS/nixpkgs/blob/03e12d1c86caab8d415f37308dd42d90dc208785/pkgs/development/compilers/flutter/flutter.nix#L73-L77

Deletion of `dart-sdk` would certainly cause issues, but it's not clear to me if something is being put back in its place - and if so, whether it includes the `snapshots/analysis_server.dart.snapshot` file?
