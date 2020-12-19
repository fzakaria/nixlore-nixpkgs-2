From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 19 Dec 2020 03:11:05 +0000
Message-ID: <89775.c748410662@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-748410662
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the new version of the NDK (22.0.7026061) requires libxml and `liblldb.so.11git`. I was able to resolve libxml with autoPatchelf. However, I now get this, even when adding lldb_11 to nativeBuildInputs:

```
autoPatchelfHook could not satisfy dependency liblldb.so.11git wanted by toolchains/llvm/prebuilt/linux-x86_64/bin/lldb
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
```

Any hints?
