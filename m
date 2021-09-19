From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sun, 19 Sep 2021 19:14:44 +0000
Message-ID: <138418.c922522293@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-922522293
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer `mainProgram` to be a recursively defined `passthru` attribute that already includes the correct output path. Requires #119942. It'd look like
```
passthru.mainProgram = "${self}/bin/main";
```
and
```nix
runCommand "greeting-text" { } ''
  ${hello.mainProgram} >$out
''
```

No function required.

Also `nativeBuildInputs` exists and should be used because it makes cross compilation work. Of course that doesn't always apply, but it is noteworthy.
