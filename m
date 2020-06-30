From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Tue, 30 Jun 2020 22:44:08 +0000
Message-ID: <91882.c652084760@nixpkgs.nixlore.dev>
In-Reply-To: <91882@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#issuecomment-652084760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure if I need to disable the sandbox?

```
[nix-shell:~/.cache/nixpkgs-review/pr-91882-1]$ nix log /nix/store/1nywh7sccp8l0x4f7wk2n5nkyi855v71-libstartup-notification-0.12.drv
warning: unknown setting 'experimental-features'
───────┬────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ STDIN
───────┼────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ @nix { "action": "setPhase", "phase": "unpackPhase" }
   2   │ unpacking sources
   3   │ unpacking source archive /nix/store/bbqnd6qxw97v4dh2dxlysp0kckfvdj51-startup-notification-0.12.tar.gz
   4   │ dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
   5   │   Referenced from: /nix/store/bzf81p8lczllrs1633zaj0rka7cz4k8g-gettext-0.20.1/lib/libintl.8.dylib
   6   │   Reason: no suitable image found.  Did find:
   7   │     /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
   8   │ /nix/store/swr2h40348gmxmsxwfyhlm6xsrjyw0cj-stdenv-darwin/setup: line 838:  1661 Abort trap: 6           tar xf "$fn"
   9   │ do not know how to unpack source archive /nix/store/bbqnd6qxw97v4dh2dxlysp0kckfvdj51-startup-notification-0.12.tar.gz
```
