From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sat, 18 Jan 2025 08:25:14 +0000
Message-ID: <252838.c2599628177@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599628177
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fangjunzhou two things intrigued me in your previous message: 

> After open Xcode for the first time, the default `LLDB_DEBUGSERVER_PATH` will be setup, and lldb on nix will use that.

What you mean by that? Where is the environment variable supposed to be _set_ after Xcode was opened for the first time?

Right now, `/usr/bin/lldb` fails on my system with an error along the lines of "missing 'lldb' tool".

I'm going to check what `xcode-select` does, thanks for the reference!

> I think ideally we should set `LLDB_DEBUGSERVER_PATH` to the `debugserver` in nixpkg

I suppose you are referring to the `xcode` nixpkgs package itself here? If so, setting that as the default could be complicated since nixpkgs exposes multiple versions of Xcode (`xcode_16_1`, etc.). But maybe this could be configured using an override.

---

**edit:** the problem was indeed caused by a devShell. Nix shells export `DEVELOPER_DIR=/nix/store/a6zrdpm5nmfz3y1f7pa8ka8w2r0cw4hc-apple-sdk-11.3` on macOS (path may vary of course), which prevents the system from using the developer tools provided by Xcode (default: `/Applications/Xcode.app/Contents/Developer`).

Ref:
- https://github.com/NixOS/nixpkgs/issues/355486
