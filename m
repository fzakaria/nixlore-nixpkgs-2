From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Thu, 22 Sep 2022 12:02:53 +0000
Message-ID: <189977.c1254925865@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1254925865
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The REPL now works, though it prints the following warnings on startup, and I don't understand why: (Darwin only)

```
warning: (arm64) /nix/store/b7srw4l9v7zh38h15xr5axh0a6pai3yv-swift-5.7-lib/bin/repl_swift(0x0000000100000000) address 0x0000000100000000 maps to more than one section: repl_swift.__TEXT and repl_swift.__TEXT
warning: (arm64) /nix/store/b7srw4l9v7zh38h15xr5axh0a6pai3yv-swift-5.7-lib/bin/repl_swift(0x0000000100000000) address 0x0000000100008000 maps to more than one section: repl_swift.__DATA_CONST and repl_swift.__DATA_CONST
warning: (arm64) /nix/store/b7srw4l9v7zh38h15xr5axh0a6pai3yv-swift-5.7-lib/bin/repl_swift(0x0000000100000000) address 0x000000010000c000 maps to more than one section: repl_swift.__DATA and repl_swift.__DATA
```

It also looks like LLDB has the ability to attach a REPL to a running process? I'm not sure how this works, and if it's available from the command-line. I've currently chosen to hide LLDB (and Clang) for Swift 'internal' use only, so as to not clobber PATH with them.

I currently tested only `aarch64-darwin`, and am still running builds for the other three platforms.

I think this is a good point for me to stop tweaking this PR. If it's okay, I'd like to focus on blocking issues, review feedback, and moving this forward with the functionality as-is.
