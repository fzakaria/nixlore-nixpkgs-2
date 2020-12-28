From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Mon, 28 Dec 2020 19:07:32 +0000
Message-ID: <97101.c751831730@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-751831730
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem seems to already start with the sandbox blocking access to the frameworks:
```log
  dyld: Library not loaded: /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon
    Referenced from: /nix/store/s42hqz0wqn2c42zj8k3i42rzwiw4ivpp-glib-2.66.3/lib/libglib-2.0.0.dylib
    Reason: no suitable image found.  Did find:
     /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon: file system sandbox blocked stat()
      /System/Library/Frameworks/Carbon.framework/Versions/A/Carbon: file system sandbox blocked stat()
```

Is [changing nix configuration](https://github.com/NixOS/nix/issues/2732#issuecomment-474150868) the only solution we have right now?
