From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_assimp:_5.1.3_=E2=86=92_5.2.5?=
Date: Tue, 10 Jan 2023 14:09:00 +0000
Message-ID: <209740.c1377339165@nixpkgs.nixlore.dev>
In-Reply-To: <209740@nixpkgs.nixlore.dev>
References: <209740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209740#issuecomment-1377339165
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't make a difference, but I tried a Linux build in a VM and it also no longer has the binary.

It looks like the binaries were disabled by default in this commit: https://github.com/assimp/assimp/commit/eee6269cd15b717a6ba6389636e463f03f0c1549

Seems from the linked issue it was a Windows-specific change. Maybe we can re-enable it in our builds?

```
cmakeFlags = [ "-DASSIMP_BUILD_ASSIMP_TOOLS=ON" ];
```

I tried Linux and Darwin builds with this flag, and both produce working binaries.
