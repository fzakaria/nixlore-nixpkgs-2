From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Mon, 16 May 2022 16:14:54 +0000
Message-ID: <173200.c1127868045@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1127868045
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it with (just one copy/paste):

```bash
COMMIT_SHA=7cc36b8ca8292957ad1371c141c6870de20b856d
NIXPKGS_STRING=github:/NANASHI0X74/nixpkgs/"${COMMIT_SHA}"
# NIXPKGS_STRING=nixpkgs

nix \
shell \
--impure \
"${NIXPKGS_STRING}"#bashInteractive \
"${NIXPKGS_STRING}"#coreutils \
"${NIXPKGS_STRING}"#flutter \
"${NIXPKGS_STRING}"#google-chrome \
"${NIXPKGS_STRING}"#which \
--command \
bash \
-c \
'export CHROME_EXECUTABLE="$(which google-chrome-stable)" \
&& flutter devices \
&& flutter create my_app \
&& cd my_app \
&& timeout 120 flutter run || test $? -eq 124 || echo Error in flutter run'
```

Got this error:
```text
Oops; flutter has exited unexpectedly: "FileSystemException: Cannot open file, path = '/home/pedro/.cache/flutter/dart-sdk/lib/dev_compiler/kernel/amd/require.js' (OS
Error: No such file or directory, errno = 2)".
Failed to find the latest git commit date: VersionCheckError: Command exited with code 128: git -c log.showSignature=false log -n 1 --pretty=format:%ad --date=iso
Standard out: 
Standard error: fatal: unsafe repository ('/nix/store/laky6zjwmm1imzdhr0rfb4m39zxwp40p-flutter-3.0.0-unwrapped' is owned by someone else)
To add an exception for this directory, call:

        git config --global --add safe.directory /nix/store/laky6zjwmm1imzdhr0rfb4m39zxwp40p-flutter-3.0.0-unwrapped

Returning 1969-12-31 21:00:00.000 instead.
A crash report has been written to /home/pedro/sandbox/sandbox/my_app/flutter_02.log.
```
