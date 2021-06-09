From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.7.1 -> 0.8.0
Date: Wed, 09 Jun 2021 19:13:14 +0000
Message-ID: <125722.c858020220@nixpkgs.nixlore.dev>
In-Reply-To: <125722@nixpkgs.nixlore.dev>
References: <125722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125722#issuecomment-858020220
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, @andrewrk !
> I have noticed you did a `checkPhase` to Zig, but the new release does not have the same file at the same place.
> Then I removed the checkPhase entirely.
> 
> Any recommendations on this?

As per https://github.com/ziglang/zig/commit/4307436b9945f814ff5731981df1d19febf3ba0a, the directory has been changed from `test/stage1/` to `test/`.

This seems to work fine:
```diff
   checkPhase = ''
     runHook preCheck
-    ./zig test --cache-dir "$TMPDIR" -I $src/test $src/test/stage1/behavior.zig
+    ./zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
     runHook postCheck
   '';
```
